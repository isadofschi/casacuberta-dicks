/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonfreeProductFixedCentralizerSigmaCore.lean`.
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
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SolvableSubgroupSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonFixedActionsNormalHallFactor
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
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
import CFSG.FeitThompson.Local.Tau13CommutingPrimeFixedEquality
import CFSG.FeitThompson.Local.TauOneHallFixedCentralizer
import CFSG.FeitThompson.Local.TauThreeHallFixedCentralizer
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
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
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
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
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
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
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.Prep05 (centralizerIn_eq)
open CFSG.FeitThompson.Prep09 (centIn_def)

universe u

variable {G : Type*} [Group G]

theorem forall_conjOnNormalized_eq_iff {V K : Subgroup G} (hVN : K ≤ normalizer (V : Set G))
    (Y : Subgroup ↥K) (h : ↥V) :
    (∀ y ∈ Y, conjOnNormalized V hVN y h = h) ↔
      (h : G) ∈ centralizer ((Y.map K.subtype : Subgroup G) : Set G) := by
  constructor
  · intro hy
    refine mem_centralizer_iff.2 ?_
    rintro g hg
    obtain ⟨y, hyY, rfl⟩ := Subgroup.mem_map.1 hg
    have hcoe := congrArg Subtype.val (hy y hyY)
    rw [conjOnNormalized_apply_coe] at hcoe
    exact mul_inv_eq_iff_eq_mul.1 hcoe
  · intro hc y hyY
    refine Subtype.ext ?_
    rw [conjOnNormalized_apply_coe]
    exact mul_inv_eq_iff_eq_mul.2
      (mem_centralizer_iff.1 hc (y : G) (Subgroup.mem_map_of_mem K.subtype hyY))

theorem setOf_conjOnNormalized_eq_iff {V K : Subgroup G} (hVN : K ≤ normalizer (V : Set G))
    (Y Z : Subgroup ↥K) :
    ({h : ↥V | ∀ y ∈ Y, conjOnNormalized V hVN y h = h}
        = {h : ↥V | ∀ y ∈ Z, conjOnNormalized V hVN y h = h}) ↔
      V ⊓ centralizer ((Y.map K.subtype : Subgroup G) : Set G)
        = V ⊓ centralizer ((Z.map K.subtype : Subgroup G) : Set G) := by
  constructor
  · intro hset
    ext z
    simp only [Subgroup.mem_inf]
    constructor
    · rintro ⟨hzV, hzc⟩
      refine ⟨hzV, (forall_conjOnNormalized_eq_iff hVN Z ⟨z, hzV⟩).1 ?_⟩
      have hz : (⟨z, hzV⟩ : ↥V) ∈ {h : ↥V | ∀ y ∈ Y, conjOnNormalized V hVN y h = h} :=
        (forall_conjOnNormalized_eq_iff hVN Y ⟨z, hzV⟩).2 hzc
      rwa [hset] at hz
    · rintro ⟨hzV, hzc⟩
      refine ⟨hzV, (forall_conjOnNormalized_eq_iff hVN Y ⟨z, hzV⟩).1 ?_⟩
      have hz : (⟨z, hzV⟩ : ↥V) ∈ {h : ↥V | ∀ y ∈ Z, conjOnNormalized V hVN y h = h} :=
        (forall_conjOnNormalized_eq_iff hVN Z ⟨z, hzV⟩).2 hzc
      rwa [← hset] at hz
  · intro heq
    ext h
    simp only [Set.mem_ofPred_eq, forall_conjOnNormalized_eq_iff hVN]
    have hmem := SetLike.ext_iff.1 heq (h : G)
    simp only [Subgroup.mem_inf] at hmem
    exact ⟨fun hh => (hmem.1 ⟨h.2, hh⟩).2, fun hh => (hmem.2 ⟨h.2, hh⟩).2⟩

theorem inf_centralizer_eq_of_semidirect [Finite G] {V J D B : Subgroup G}
    (hJV : J ≤ normalizer (V : Set G)) (hJsolv : Group.IsSolvable ↥J)
    (hDJ : D ≤ J) (hBJ : B ≤ J) (hsup : D ⊔ B = J) (hinf : D ⊓ B = ⊥)
    (hcop : (Nat.card ↥D).Coprime (Nat.card ↥B)) (hDnorm : J ≤ normalizer (D : Set G))
    (hD : ∀ Y : Subgroup G, Y ≠ ⊥ → Y ≤ D →
      V ⊓ centralizer (Y : Set G) = V ⊓ centralizer (D : Set G))
    (hB : ∀ Y : Subgroup G, Y ≠ ⊥ → Y ≤ B →
      V ⊓ centralizer (Y : Set G) = V ⊓ centralizer (B : Set G))
    (hDB : V ⊓ centralizer (D : Set G) = V ⊓ centralizer (B : Set G))
    {X : Subgroup G} (hX : X ≠ ⊥) (hXJ : X ≤ J) :
    V ⊓ centralizer (X : Set G) = V ⊓ centralizer (J : Set G) := by
  have := hJsolv
  have : (D.subgroupOf J).Normal := Subgroup.normal_subgroupOf_of_le_normalizer hDnorm
  have hmapD : (D.subgroupOf J).map J.subtype = D := Subgroup.map_subgroupOf_eq_of_le hDJ
  have hmapB : (B.subgroupOf J).map J.subtype = B := Subgroup.map_subgroupOf_eq_of_le hBJ
  have hmapX : (X.subgroupOf J).map J.subtype = X := Subgroup.map_subgroupOf_eq_of_le hXJ
  have hmapTop : (⊤ : Subgroup ↥J).map J.subtype = J := by
    rw [← Subgroup.subgroupOf_self J, Subgroup.map_subgroupOf_eq_of_le le_rfl]
  have hmapne : ∀ Y : Subgroup ↥J, Y ≠ ⊥ → (Y.map J.subtype : Subgroup G) ≠ ⊥ := fun Y hY h =>
    hY ((Subgroup.map_eq_bot_iff_of_injective _ (Subgroup.subtype_injective J)).1 h)
  have hsup' : D.subgroupOf J ⊔ B.subgroupOf J = ⊤ := by
    rw [← Subgroup.subgroupOf_sup (A := D) (A' := B) hDJ hBJ, hsup, Subgroup.subgroupOf_self]
  have hinf' : D.subgroupOf J ⊓ B.subgroupOf J = ⊥ := by
    rw [Subgroup.subgroupOf, Subgroup.subgroupOf, ← Subgroup.comap_inf, hinf]
    simp
  have hcop' : (Nat.card ↥(D.subgroupOf J)).Coprime (Nat.card ↥(B.subgroupOf J)) := by
    rwa [natCard_subgroupOf hDJ, natCard_subgroupOf hBJ]
  have hmain := fixedPoints_eq_of_semidirect_mulAut_hom (ρ := conjOnNormalized V hJV)
    hsup' hinf' hcop'
    (fun Y hY hYD => (setOf_conjOnNormalized_eq_iff hJV Y (D.subgroupOf J)).2 (by
      rw [hmapD]
      exact hD _ (hmapne Y hY) (by rw [← hmapD]; exact Subgroup.map_mono hYD)))
    (fun Y hY hYB => (setOf_conjOnNormalized_eq_iff hJV Y (B.subgroupOf J)).2 (by
      rw [hmapB]
      exact hB _ (hmapne Y hY) (by rw [← hmapB]; exact Subgroup.map_mono hYB)))
    ((setOf_conjOnNormalized_eq_iff hJV (D.subgroupOf J) (B.subgroupOf J)).2 (by
      rw [hmapD, hmapB]; exact hDB))
    (X := X.subgroupOf J) (fun h => hX (by rw [← hmapX, h, Subgroup.map_bot]))
  have htop : {h : ↥V | ∀ j : ↥J, conjOnNormalized V hJV j h = h}
      = {h : ↥V | ∀ j ∈ (⊤ : Subgroup ↥J), conjOnNormalized V hJV j h = h} := by
    ext h; simp
  rw [htop] at hmain
  have hfin := (setOf_conjOnNormalized_eq_iff hJV (X.subgroupOf J) ⊤).1 hmain
  rwa [hmapX, hmapTop] at hfin

theorem FNI_tau13_nonfree_product_fixed_centralizer
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_tau13_nonfree_product_fixed_centralizer.{u} := by
  intro G _ _ hG M E E₁ E₂ E₃ hfac hb X hXJ hXne
  have hamb04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hamb09 : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hM : IsCoatom M := hfac.isSigmaComplement.isCoatom
  have hsd := hfac.isSigmaComplement.semidirect
  have hEM : E ≤ M := hsd.right_le
  have hE₁E : E₁ ≤ E := hfac.le_E₁
  have hE₃E : E₃ ≤ E := hfac.le_E₃
  have hsigma04 : _root_.CFSG.FeitThompson.IsSigmaComplement M E := ⟨hM, hsd⟩
  have hsplit04 : _root_.CFSG.FeitThompson.IsNormalizedTauHallSplitting M E E₁ E₂ E₃ :=
    { le_E₁ := hfac.le_E₁
      le_E₂ := hfac.le_E₂
      le_E₃ := hfac.le_E₃
      isHall_E₁ := hfac.hall_E₁
      isHall_E₂ := hfac.hall_E₂
      isHall_E₃ := hfac.hall_E₃
      outer := hfac.semidirect_E
      inner := hfac.semidirect_E₂₁
      isCyclic_E₁ := hfac.isCyclic_E₁
      isCyclic_E₃ := hfac.isCyclic_E₃
      le_commutator_E₃ := hfac.le_commutator_E₃
      normal_E₂_sup_E₃ := hfac.normalizes_E₂E₃
      centralizer_E₃ := by rw [← centralizerIn_eq]; exact hfac.centralizer_E₃ }
  have hkey1 : ∀ Y : Subgroup G, Y ≠ ⊥ → Y ≤ E₁ →
      sigmaCore M ⊓ centralizer (Y : Set G) = sigmaCore M ⊓ centralizer (E₁ : Set G) := by
    intro Y hY hYE₁
    have h := (FTS_tau_one_hall_fixed_centralizer h₁ h₅ h₆ G hamb09 M hM E hEM hsd E₁ hE₁E
      hfac.hall_E₁).2 Y hYE₁ hY
    rwa [centIn_def, centIn_def] at h
  have hkey3 : ∀ Y : Subgroup G, Y ≠ ⊥ → Y ≤ E₃ →
      sigmaCore M ⊓ centralizer (Y : Set G) = sigmaCore M ⊓ centralizer (E₃ : Set G) :=
    fun Y hY hYE₃ => FNI_tau_three_hall_fixed_centralizer h₆ G hamb04 M E E₁ E₂ E₃ hsigma04
      hsplit04 Y hYE₃ hY
  obtain ⟨b, hbE₁, hbne, hbcent⟩ := hb
  have hborder : orderOf b ≠ 1 := fun h => hbne (orderOf_eq_one_iff.1 h)
  obtain ⟨p, hp, hpb⟩ := Nat.exists_prime_and_dvd hborder
  have hpcard : p ∣ Nat.card ↥(zpowers b) := by rw [Nat.card_zpowers]; exact hpb
  obtain ⟨x, hxb, hx⟩ := exists_mem_orderOf_eq_of_dvd hp hpcard
  have hPcard : Nat.card ↥(zpowers x) = p := by rw [Nat.card_zpowers, hx]
  have hPb : (zpowers x : Subgroup G) ≤ zpowers b := zpowers_le.2 hxb
  have hPE₁ : (zpowers x : Subgroup G) ≤ E₁ := hPb.trans (zpowers_le.2 hbE₁)
  have hPne : (zpowers x : Subgroup G) ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hPcard
    exact hp.ne_one hPcard.symm
  have hpτ : p ∈ tau1Primes M := by
    refine (isHallPiSubgroup_iff.1 hfac.hall_E₁).1 p ?_
    rw [natCard_subgroupOf hE₁E]
    exact Nat.mem_primeFactors.2
      ⟨hp, (hPcard ▸ Subgroup.card_dvd_of_le hPE₁ : p ∣ Nat.card ↥E₁), Nat.card_pos.ne'⟩
  have hcentne : (E₃ ⊓ centralizer ((zpowers x : Subgroup G) : Set G) : Subgroup G) ≠ ⊥ := by
    intro h
    refine hbcent (le_bot_iff.1 ?_)
    rw [centralizerIn_eq, ← h]
    exact inf_le_inf_left _ (centralizer_le (SetLike.coe_subset_coe.2 hPb))
  obtain ⟨r, hr, hrdvd⟩ : ∃ r, r.Prime ∧
      r ∣ Nat.card ↥(E₃ ⊓ centralizer ((zpowers x : Subgroup G) : Set G) : Subgroup G) :=
    Nat.exists_prime_and_dvd fun hc => hcentne (Subgroup.card_eq_one.1 hc)
  obtain ⟨y, hyC, hy⟩ := exists_mem_orderOf_eq_of_dvd hr hrdvd
  have hRcard : Nat.card ↥(zpowers y) = r := by rw [Nat.card_zpowers, hy]
  have hRcent : (zpowers y : Subgroup G) ≤ E₃ ⊓ centralizer ((zpowers x : Subgroup G) : Set G) :=
    zpowers_le.2 hyC
  have hRE₃ : (zpowers y : Subgroup G) ≤ E₃ := hRcent.trans inf_le_left
  have hRne : (zpowers y : Subgroup G) ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hRcard
    exact hr.ne_one hRcard.symm
  have hPR := FNI_tau13_commuting_prime_fixed_equality h₁ h₂ h₃ h₄ h₅ h₆ G hamb04 M E E₁ E₂ E₃
    hsigma04 hsplit04 p r (zpowers x) (zpowers y) hpτ hPE₁ hPcard hr hRcent hRcard
  have hDB : sigmaCore M ⊓ centralizer (E₃ : Set G) = sigmaCore M ⊓ centralizer (E₁ : Set G) := by
    rw [← hkey3 _ hRne hRE₃, ← hPR, hkey1 _ hPne hPE₁]
  have hJE : (E₃ ⊔ E₁ : Subgroup G) ≤ E := sup_le hE₃E hE₁E
  have hJM : (E₃ ⊔ E₁ : Subgroup G) ≤ M := hJE.trans hEM
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have hJsolv : Group.IsSolvable ↥(E₃ ⊔ E₁ : Subgroup G) := @isSolvable_of_le _ _ _ _ hJM hMsolv
  have hJV : (E₃ ⊔ E₁ : Subgroup G) ≤ normalizer ((sigmaCore M : Subgroup G) : Set G) :=
    hJM.trans (le_normalizer_sigmaCore M)
  have hinf : (E₃ ⊓ E₁ : Subgroup G) = ⊥ :=
    le_bot_iff.1 (hfac.semidirect_E.inf_eq_bot ▸
      inf_le_inf_left _ (le_sup_right : E₁ ≤ E₂ ⊔ E₁))
  have hDnorm : (E₃ ⊔ E₁ : Subgroup G) ≤ normalizer (E₃ : Set G) :=
    hJE.trans hfac.semidirect_E.le_normalizer
  have hcop : (Nat.card ↥E₃).Coprime (Nat.card ↥E₁) := by
    refine Nat.coprime_of_dvd fun k hk hk3 hk1 => ?_
    have hk3' : k ∈ tau3Primes M := by
      refine (isHallPiSubgroup_iff.1 hfac.hall_E₃).1 k ?_
      rw [natCard_subgroupOf hE₃E]
      exact Nat.mem_primeFactors.2 ⟨hk, hk3, Nat.card_pos.ne'⟩
    have hk1' : k ∈ tau1Primes M := by
      refine (isHallPiSubgroup_iff.1 hfac.hall_E₁).1 k ?_
      rw [natCard_subgroupOf hE₁E]
      exact Nat.mem_primeFactors.2 ⟨hk, hk1, Nat.card_pos.ne'⟩
    exact Set.disjoint_left.1 (disjoint_tau1Primes_tau3Primes M) hk1' hk3'
  rw [centralizerIn_eq, centralizerIn_eq]
  exact inf_centralizer_eq_of_semidirect hJV hJsolv le_sup_left le_sup_right rfl hinf hcop hDnorm
    (fun Y hY hYD => hkey3 Y hY hYD) (fun Y hY hYB => hkey1 Y hY hYB) hDB hXne hXJ

end

end CFSG.FeitThompson.Proofs
