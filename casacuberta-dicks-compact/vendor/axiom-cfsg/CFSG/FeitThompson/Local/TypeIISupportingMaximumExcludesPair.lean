/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypeIISupportingMaximumExcludesPair.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.FreeActionKernelGrowthProperInvariant
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.ExponentComplementCyclicHallAction
import CFSG.FeitThompson.OddOrder.PConfigAlignDerivedComplement
import CFSG.FeitThompson.OddOrder.PTypeClausesIndependentOfComplement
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup
open CFSG.FeitThompson
open CFSG.FeitThompson (conjSubgroup conjSubgroup_eq mem_conjSubgroup
  hallCoreIn hallCoreIn_eq hallCoreIn_le)
open CFSG.FeitThompson.Prep05 (IsMinimalSimpleOdd hallCoreOf
  centralizerIn centralizerIn_eq IsFixedPointFreeOn)

universe u

variable {G : Type*} [Group G]

theorem natCard_subgroupOf_eq {H K : Subgroup G} (h : H ≤ K) :
    Nat.card ↥(H.subgroupOf K) = Nat.card ↥H :=
  Nat.card_congr (Subgroup.subgroupOfEquivOfLe h).toEquiv

theorem le_of_subgroupOf_le_subgroupOf {A B L : Subgroup G} (hA : A ≤ L)
    (h : A.subgroupOf L ≤ B.subgroupOf L) : A ≤ B := by
  intro x hx
  exact h (show (⟨x, hA hx⟩ : ↥L) ∈ A.subgroupOf L from hx)

theorem mem_conjSubgroup_iff {Y : Subgroup G} {g x : G} :
    x ∈ conjSubgroup Y g ↔ g * x * g⁻¹ ∈ Y := by
  rw [mem_conjSubgroup]
  refine ⟨fun ⟨y, hy, hyx⟩ => ?_, fun hx => ⟨g * x * g⁻¹, hx, by group⟩⟩
  have h : g * x * g⁻¹ = y := by rw [← hyx]; group
  rw [h]; exact hy

theorem conjSubgroup_conjSubgroup_inv (Y : Subgroup G) (g : G) :
    conjSubgroup (conjSubgroup Y g) g⁻¹ = Y := by
  ext x
  rw [mem_conjSubgroup_iff, mem_conjSubgroup_iff]
  have h : g * (g⁻¹ * x * g⁻¹⁻¹) * g⁻¹ = x := by group
  rw [h]

theorem conjSubgroup_eq_self_of_mem {L : Subgroup G} {g : G} (hg : g ∈ L) :
    conjSubgroup L g = L := by
  ext x
  rw [mem_conjSubgroup_iff]
  refine ⟨fun h => ?_, fun h => mul_mem (mul_mem hg h) (inv_mem hg)⟩
  have hx : g⁻¹ * (g * x * g⁻¹) * g = x := by group
  rw [← hx]
  exact mul_mem (mul_mem (inv_mem hg) h) hg

theorem natCard_conjSubgroup (Y : Subgroup G) (g : G) :
    Nat.card ↥(conjSubgroup Y g) = Nat.card ↥Y := by
  rw [conjSubgroup_eq]
  exact Subgroup.card_map_of_injective fun _ _ h => (MulAut.conj g⁻¹).injective h

theorem conjSubgroup_mono {A B : Subgroup G} (h : A ≤ B) (g : G) :
    conjSubgroup A g ≤ conjSubgroup B g := fun _ hx =>
  mem_conjSubgroup_iff.2 (h (mem_conjSubgroup_iff.1 hx))

theorem conjSubgroup_le_normalizer_conjSubgroup {A B : Subgroup G}
    (h : A ≤ normalizer (B : Set G)) (g : G) :
    conjSubgroup A g ≤ normalizer ((conjSubgroup B g : Subgroup G) : Set G) := by
  intro x hx
  rw [mem_conjSubgroup_iff] at hx
  rw [Subgroup.mem_set_normalizer_iff]
  intro y
  have key := Subgroup.mem_set_normalizer_iff.1 (h hx) (g * y * g⁻¹)
  simp only [SetLike.mem_coe, mem_conjSubgroup_iff] at key ⊢
  have heq : g * x * g⁻¹ * (g * y * g⁻¹) * (g * x * g⁻¹)⁻¹ = g * (x * y * x⁻¹) * g⁻¹ := by group
  rw [key, heq]

theorem map_conj_conjSubgroup (Y : Subgroup G) (a g : G) :
    (conjSubgroup Y g).map (MulAut.conj a : G →* G) = Y.map (MulAut.conj (a * g⁻¹) : G →* G) := by
  rw [conjSubgroup_eq, Subgroup.map_map]
  congr 1
  ext x
  simp [MulAut.conj_apply, mul_assoc]

theorem mem_normalizer_of_map_conj_eq {A : Subgroup G} {a : G}
    (h : A.map (MulAut.conj a : G →* G) = A) : a ∈ normalizer (A : Set G) := by
  rw [mem_normalizer_iff_conj_image_eq]
  have hh := congrArg (fun S : Subgroup G => (S : Set G)) h
  simpa [Subgroup.coe_map] using hh

theorem commute_of_normal_of_disjoint {L U W₁ Q : Subgroup G} (hUL : U ≤ L) (hQL : Q ≤ L)
    (hQnormal : (Q.subgroupOf L).Normal) (hW₁Q : W₁ ≤ Q)
    (hW₁U : W₁ ≤ normalizer (U : Set G)) (hdisj : U ⊓ Q = ⊥)
    {u w : G} (hu : u ∈ U) (hw : w ∈ W₁) : u * w = w * u := by
  have huL : u ∈ L := hUL hu
  have hcU : u⁻¹ * (w⁻¹ * u * w) ∈ U := by
    refine mul_mem (inv_mem hu) ?_
    have h3 := (Subgroup.mem_set_normalizer_iff.1 (hW₁U (inv_mem hw)) u).1 hu
    have h2 : w⁻¹ * u * w = w⁻¹ * u * w⁻¹⁻¹ := by group
    rw [h2]; exact h3
  have hcQ : u⁻¹ * (w⁻¹ * u * w) ∈ Q := by
    have hQconj : ∀ x ∈ Q, ∀ y ∈ L, y * x * y⁻¹ ∈ Q := by
      intro x hx y hy
      have hmem := hQnormal.conj_mem ⟨x, hQL hx⟩ hx ⟨y, hy⟩
      simpa [Subgroup.mem_subgroupOf] using hmem
    have h1 : u⁻¹ * w⁻¹ * u ∈ Q := by
      have := hQconj w⁻¹ (inv_mem (hW₁Q hw)) u⁻¹ (inv_mem huL)
      simpa using this
    have h2 : u⁻¹ * (w⁻¹ * u * w) = u⁻¹ * w⁻¹ * u * w := by group
    rw [h2]
    exact mul_mem h1 (hW₁Q hw)
  have hcbot : u⁻¹ * (w⁻¹ * u * w) = 1 := by
    have hmem : u⁻¹ * (w⁻¹ * u * w) ∈ U ⊓ Q := ⟨hcU, hcQ⟩
    rw [hdisj] at hmem
    simpa using hmem
  have hfix : w⁻¹ * u * w = u := (inv_mul_eq_one.1 hcbot).symm
  calc u * w = w * (w⁻¹ * u * w) := by group
    _ = w * u := by rw [hfix]

variable [Finite G]

theorem relIndex_conjSubgroup {A B : Subgroup G} (hAB : A ≤ B) (g : G) :
    (conjSubgroup A g).relIndex (conjSubgroup B g) = A.relIndex B := by
  refine Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := ↥A)) ?_
  calc Nat.card ↥A * (conjSubgroup A g).relIndex (conjSubgroup B g)
      = Nat.card ↥(conjSubgroup A g) * (conjSubgroup A g).relIndex (conjSubgroup B g) := by
        rw [natCard_conjSubgroup]
    _ = Nat.card ↥(conjSubgroup B g) := natCard_mul_relIndex (conjSubgroup_mono hAB g)
    _ = Nat.card ↥B := natCard_conjSubgroup B g
    _ = Nat.card ↥A * A.relIndex B := (natCard_mul_relIndex hAB).symm

omit [Finite G] in
theorem isHallSubgroup_subgroupOf {A B : Subgroup G} (hAB : A ≤ B)
    (h : (Nat.card ↥A).Coprime (A.relIndex B)) :
    IsHallSubgroup ((Nat.card ↥A).primeFactors : Set ℕ) (A.subgroupOf B) := by
  have hc : (Nat.card ↥(A.subgroupOf B)).Coprime (A.subgroupOf B).index := by
    rw [natCard_subgroupOf_eq hAB]; exact h
  have hH := isHallSubgroup_primeFactors_natCard hc
  rwa [natCard_subgroupOf_eq hAB] at hH

theorem coprime_natCard_relIndex_hallCoreIn (T : Subgroup G) :
    (Nat.card ↥(hallCoreIn T)).Coprime ((hallCoreIn T).relIndex T) := by
  have h := coprime_natCard_index_hallCore (X := ↥T)
  rw [← subgroupOf_hallCoreIn_eq T] at h
  rw [← natCard_subgroupOf_eq (hallCoreIn_le T)]
  exact h

theorem coprime_natCard_natCard_W₁ {M U W₁ W₂ : Subgroup G}
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    (Nat.card ↥U).Coprime (Nat.card ↥W₁) :=
  (Nat.Coprime.coprime_dvd_right (Subgroup.card_dvd_of_le hc.le_commutator_E)
    hc.coprime_natCard_W₁_natCard_commutator).symm

theorem coprime_natCard_relIndex_of_semidirect {M U W₁ W₂ P : Subgroup G}
    (hc : IsWitnessedPConfiguration M U W₁ W₂)
    (hsdM : FreeCore.IsInternalSemidirectProduct M P (U ⊔ W₁))
    (hsdU : FreeCore.IsInternalSemidirectProduct (U ⊔ W₁) U W₁)
    (hcop : Nat.Coprime (Nat.card ↥P) (Nat.card ↥U * Nat.card ↥W₁)) :
    (Nat.card ↥U).Coprime (U.relIndex M) := by
  have hUM : U ≤ M := hsdU.left_le.trans hsdM.right_le
  have hidx : U.relIndex M = Nat.card ↥P * Nat.card ↥W₁ := by
    refine Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := ↥U)) ?_
    rw [natCard_mul_relIndex hUM, hsdM.natCard_eq_mul, hsdU.natCard_eq_mul]
    ring
  rw [hidx]
  exact Nat.Coprime.mul_right
    (Nat.Coprime.coprime_dvd_right (Dvd.intro _ rfl) hcop).symm
    (coprime_natCard_natCard_W₁ hc)

theorem ne_conjSubgroup_left {M U W₁ W₂ L P : Subgroup G}
    (hsolvL : Group.IsSolvable ↥L)
    (hc : IsWitnessedPConfiguration M U W₁ W₂)
    (hsdM : FreeCore.IsInternalSemidirectProduct M P (U ⊔ W₁))
    (hsdU : FreeCore.IsInternalSemidirectProduct (U ⊔ W₁) U W₁)
    (hcopP : Nat.Coprime (Nat.card ↥P) (Nat.card ↥U * Nat.card ↥W₁))
    (hNU : normalizer (U : Set G) ≤ L)
    (hNUM : ¬ normalizer (U : Set G) ≤ M) (g : G) : L ≠ conjSubgroup M g := by
  intro hLM
  have hUL : U ≤ L := Subgroup.le_normalizer.trans hNU
  have hUM : U ≤ M := hsdU.left_le.trans hsdM.right_le
  have hUHall : (Nat.card ↥U).Coprime (U.relIndex M) :=
    coprime_natCard_relIndex_of_semidirect hc hsdM hsdU hcopP
  have hUgL : conjSubgroup U g ≤ L := hLM ▸ conjSubgroup_mono hUM g
  have hUgcard : Nat.card ↥(conjSubgroup U g) = Nat.card ↥U := natCard_conjSubgroup U g
  have hUgIdx : (conjSubgroup U g).relIndex L = U.relIndex M := by
    rw [hLM]; exact relIndex_conjSubgroup hUM g
  have hUgHall : (Nat.card ↥(conjSubgroup U g)).Coprime ((conjSubgroup U g).relIndex L) := by
    rw [hUgcard, hUgIdx]; exact hUHall
  have hUidxL : U.relIndex L = (conjSubgroup U g).relIndex L := by
    refine Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := ↥U)) ?_
    rw [natCard_mul_relIndex hUL, ← hUgcard, natCard_mul_relIndex hUgL]
  have hUHallL : (Nat.card ↥U).Coprime (U.relIndex L) := by
    rw [hUidxL, ← hUgcard]; exact hUgHall
  have h1 : IsHallSubgroup ((Nat.card ↥U).primeFactors : Set ℕ)
      ((conjSubgroup U g).subgroupOf L) := by
    have h := isHallSubgroup_subgroupOf hUgL hUgHall
    rwa [hUgcard] at h
  have h2 : IsHallSubgroup ((Nat.card ↥U).primeFactors : Set ℕ) (U.subgroupOf L) :=
    isHallSubgroup_subgroupOf hUL hUHallL
  obtain ⟨c, hc'⟩ := exists_map_conj_eq_of_isHallSubgroup h1 h2
  have hconj : (conjSubgroup U g).map (MulAut.conj (c : G) : G →* G) = U :=
    map_conj_eq_of_map_conj_subgroupOf hUgL hUL hc'
  rw [map_conj_conjSubgroup] at hconj
  have hmem : (c : G) * g⁻¹ ∈ normalizer (U : Set G) := mem_normalizer_of_map_conj_eq hconj
  have hgL : g ∈ L := by
    have hcgL : (c : G) * g⁻¹ ∈ L := hNU hmem
    have hinv : g⁻¹ ∈ L := by simpa using mul_mem (inv_mem c.2) hcgL
    simpa using inv_mem hinv
  have hML : M = L := by
    have h := conjSubgroup_conjSubgroup_inv M g
    rw [← hLM, conjSubgroup_eq_self_of_mem (inv_mem hgL)] at h
    exact h.symm
  exact hNUM (hML ▸ hNU)

theorem le_conjSubgroup_hallCoreIn {T L W₁ : Subgroup G} {g : G} (hLT : L = conjSubgroup T g)
    {q p : ℕ} (hq : Nat.card ↥W₁ = q) (hp : p ≠ 0) (hQ : Nat.card ↥(hallCoreIn T) = q ^ p)
    (hW₁L : W₁ ≤ L) : W₁ ≤ conjSubgroup (hallCoreIn T) g := by
  set Q : Subgroup G := conjSubgroup (hallCoreIn T) g with hQdef
  have hQL : Q ≤ L := hLT ▸ conjSubgroup_mono (hallCoreIn_le T) g
  have hQcard : Nat.card ↥Q = q ^ p := by rw [hQdef, natCard_conjSubgroup, hQ]
  have hQnormal : (Q.subgroupOf L).Normal := by
    refine (Subgroup.normal_subgroupOf_iff_le_normalizer hQL).2 ?_
    rw [hLT, hQdef]
    exact conjSubgroup_le_normalizer_conjSubgroup (le_normalizer_map_subtype_hallCore T) g
  have hQHall : (Nat.card ↥Q).Coprime (Q.relIndex L) := by
    have hidx : Q.relIndex L = (hallCoreIn T).relIndex T := by
      rw [hQdef, hLT]; exact relIndex_conjSubgroup (hallCoreIn_le T) g
    rw [hidx, hQdef, natCard_conjSubgroup]
    exact coprime_natCard_relIndex_hallCoreIn T
  have hQhp : IsHallSubgroup ((Nat.card ↥Q).primeFactors : Set ℕ) (Q.subgroupOf L) :=
    isHallSubgroup_subgroupOf hQL hQHall
  have hπ : ((Nat.card ↥Q).primeFactors : Set ℕ) = (q.primeFactors : Set ℕ) := by
    rw [hQcard, Nat.primeFactors_pow _ hp]
  rw [hπ] at hQhp
  have hW₁pi : IsPiSubgroup (q.primeFactors : Set ℕ) (W₁.subgroupOf L) := by
    rw [isPiSubgroup_iff, natCard_subgroupOf_eq hW₁L, hq]
    exact fun r hr => hr
  have : (Q.subgroupOf L).Normal := hQnormal
  exact le_of_subgroupOf_le_subgroupOf hW₁L (hQhp.isHallPiSubgroup.le_of_isPiSubgroup hW₁pi)

theorem ne_conjSubgroup_right {T U W₁ L : Subgroup G}
    {p q : ℕ} (hp : p ≠ 0) (hq : Nat.card ↥W₁ = q)
    (hQcard : Nat.card ↥(hallCoreIn T) = q ^ p)
    (hUne : U ≠ ⊥) (hUW₁ : (Nat.card ↥U).Coprime q)
    (hffp : IsFixedPointFreeOn U W₁) (hW₁ne : W₁ ≠ ⊥)
    (hNU : normalizer (U : Set G) ≤ L)
    (hsdU : FreeCore.IsInternalSemidirectProduct (U ⊔ W₁) U W₁) (g : G) :
    L ≠ conjSubgroup T g := by
  intro hLT
  have hW₁NU : W₁ ≤ normalizer (U : Set G) := hsdU.right_le.trans hsdU.le_normalizer
  have hUL : U ≤ L := Subgroup.le_normalizer.trans hNU
  have hW₁L : W₁ ≤ L := hW₁NU.trans hNU
  have hW₁Q : W₁ ≤ conjSubgroup (hallCoreIn T) g :=
    le_conjSubgroup_hallCoreIn hLT hq hp hQcard hW₁L
  set Qg : Subgroup G := conjSubgroup (hallCoreIn T) g with hQg
  have hQgL : Qg ≤ L := hLT ▸ conjSubgroup_mono (hallCoreIn_le T) g
  have hQgnormal : (Qg.subgroupOf L).Normal := by
    refine (Subgroup.normal_subgroupOf_iff_le_normalizer hQgL).2 ?_
    rw [hLT, hQg]
    exact conjSubgroup_le_normalizer_conjSubgroup (le_normalizer_map_subtype_hallCore T) g
  have hQgcard : Nat.card ↥Qg = q ^ p := by rw [hQg, natCard_conjSubgroup, hQcard]
  have hdisj : U ⊓ Qg = ⊥ := by
    refine disjoint_iff.1 (Subgroup.disjoint_of_coprime_natCard ?_)
    rw [hQgcard]
    exact hUW₁.pow_right p
  have hcomm : ∀ u ∈ U, ∀ w ∈ W₁, u * w = w * u := fun u hu w hw =>
    commute_of_normal_of_disjoint hUL hQgL hQgnormal hW₁Q hW₁NU hdisj hu hw
  obtain ⟨w, hw⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hW₁ne
  have hw1 : (w : G) ≠ 1 := by simpa using hw
  have hUcent : U ≤ centralizer ((zpowers (w : G) : Subgroup G) : Set G) := by
    intro u hu
    rw [Subgroup.mem_centralizer_iff]
    intro z hz
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.1 hz
    have hcw : Commute u (w : G) := hcomm u hu (w : G) w.2
    have hres := (hcw.zpow_right k).eq
    rw [← hk]
    exact hres.symm
  have hbot : centralizerIn U (zpowers (w : G)) = ⊥ := hffp (w : G) w.2 hw1
  rw [centralizerIn_eq, inf_eq_left.2 hUcent] at hbot
  exact hUne hbot

theorem FBG_type_II_supporting_maximum_excludes_pair
    (h₁ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FBG_type_II_supporting_maximum_excludes_pair.{u} := by
  intro G _ _ hG M T U V W₁ W₂ hM hT _hMT hcM hcT hII _hcyc _hMTcap hcover L hL hNU
    _P _Q _H _hP _hQ _hH p q hp hq
  have hG' : IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨-, hpp, -, -, -, -, hUne, -, hsdM, hsdU, hcopP, hffp, -, -, -, -, -, -, -, -, -, -, -,
    -⟩ := h₁ G hG' M U W₁ W₂ hM hcM p q hp hq
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, hQcard, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₁ G hG' T V W₂ W₁ hT hcT q p hq hp
  have hQcard' : Nat.card ↥(hallCoreIn T) = q ^ p := hQcard
  have hsolvM : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  obtain ⟨-, -, -, hNUM, -, -⟩ := hII.clauses_of_isWitnessedPConfiguration hsolvM hcM
  have hsolvL : Group.IsSolvable ↥L := hG.isSolvable_of_ne_top L hL.1
  have hleft : ∀ g : G, L ≠ conjSubgroup M g :=
    ne_conjSubgroup_left hsolvL hcM hsdM hsdU hcopP hNU hNUM
  have hright : ∀ g : G, L ≠ conjSubgroup T g := by
    refine ne_conjSubgroup_right hpp.pos.ne' hq.symm hQcard' hUne ?_ hffp hcM.ne_bot_W₁ hNU hsdU
    rw [hq]; exact coprime_natCard_natCard_W₁ hcM
  refine ⟨hleft, hright, ?_⟩
  by_contra hI
  rcases hcover L hL hI with ⟨g, hg⟩ | ⟨g, hg⟩
  · exact hleft g hg
  · exact hright g hg

end

end CFSG.FeitThompson.Proofs
