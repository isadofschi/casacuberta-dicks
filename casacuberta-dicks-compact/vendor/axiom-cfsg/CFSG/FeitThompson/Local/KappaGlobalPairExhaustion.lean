/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaGlobalPairExhaustion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.PrimeConstituentsOfElement
import CFSG.FeitThompson.Foundations.SolvableHallExistence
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
import CFSG.FeitThompson.Local.KappaPairMixedDensity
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
import CFSG.FeitThompson.Local.SigmaCoreConjugation
import CFSG.FeitThompson.Local.SignalizerProductComponents
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.CommutingSubgroupsJoinProduct
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Rat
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
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson.Prep03

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] {π : Set ℕ} {X Y : Subgroup G} {c : G}

theorem conjSub_eq_map (Y : Subgroup G) (c : G) :
    conjSub Y c = Y.map (MulAut.conj c⁻¹ : G →* G) := rfl

theorem mem_conjSub {x : G} : x ∈ conjSub Y c ↔ c * x * c⁻¹ ∈ Y := by
  simp only [conjSub_eq_map, Subgroup.mem_map]
  constructor
  · rintro ⟨y, hy, rfl⟩
    simpa [MulAut.conj, mul_assoc] using hy
  · intro h
    exact ⟨c * x * c⁻¹, h, by simp [MulAut.conj, mul_assoc]⟩

theorem mem_conjSet {S : Set G} {x : G} : x ∈ conjSet S c ↔ c * x * c⁻¹ ∈ S := by
  simp only [conjSet, Set.mem_image]
  constructor
  · rintro ⟨y, hy, rfl⟩; simpa [mul_assoc] using hy
  · intro h; exact ⟨c * x * c⁻¹, h, by group⟩

theorem coe_conjSub (Y : Subgroup G) (c : G) :
    ((conjSub Y c : Subgroup G) : Set G) = conjSet (Y : Set G) c := by
  ext x; simp only [SetLike.mem_coe, mem_conjSub, mem_conjSet]

theorem conjSet_sdiff (S T : Set G) (c : G) :
    conjSet (S \ T) c = conjSet S c \ conjSet T c := by
  ext x; simp only [Set.mem_sdiff, mem_conjSet]

theorem conjSet_union (S T : Set G) (c : G) :
    conjSet (S ∪ T) c = conjSet S c ∪ conjSet T c := by
  ext x; simp only [Set.mem_union, mem_conjSet]

theorem conjSet_singleton (x c : G) : conjSet ({x} : Set G) c = {c⁻¹ * x * c} := by
  simp [conjSet]

theorem conjSub_mono (h : Y ≤ X) (c : G) : conjSub Y c ≤ conjSub X c := Subgroup.map_mono h

theorem natCard_conjSub (Y : Subgroup G) (c : G) : Nat.card (conjSub Y c) = Nat.card Y :=
  Subgroup.card_map_of_injective (MulAut.conj c⁻¹).injective

theorem conjSub_sup (Y X : Subgroup G) (c : G) :
    conjSub (Y ⊔ X) c = conjSub Y c ⊔ conjSub X c := Subgroup.map_sup _ _ _

theorem conjSub_inf (Y X : Subgroup G) (c : G) :
    conjSub (Y ⊓ X) c = conjSub Y c ⊓ conjSub X c :=
  Subgroup.map_inf _ _ _ (MulAut.conj c⁻¹).injective

theorem conjSub_eq_bot_iff : conjSub Y c = ⊥ ↔ Y = ⊥ :=
  Subgroup.map_eq_bot_iff_of_injective _ (MulAut.conj c⁻¹).injective

theorem conjSub_conjSub (Y : Subgroup G) (c d : G) :
    conjSub (conjSub Y c) d = conjSub Y (c * d) := by
  ext x; simp [mem_conjSub, mul_assoc]

@[simp] theorem conjSub_one (Y : Subgroup G) : conjSub Y 1 = Y := by ext x; simp [mem_conjSub]

theorem relIndex_conjSub (Y X : Subgroup G) (c : G) :
    (conjSub Y c).relIndex (conjSub X c) = Y.relIndex X := by
  rw [conjSub_eq_map, conjSub_eq_map, Subgroup.relIndex_map_map]
  have hk : ((MulAut.conj c⁻¹ : G →* G)).ker = ⊥ :=
    (MonoidHom.ker_eq_bot_iff _).2 (MulAut.conj c⁻¹).injective
  rw [hk, sup_bot_eq, sup_bot_eq]

theorem conjSub_centralizer (S : Set G) (c : G) :
    conjSub (centralizer S) c = centralizer (conjSet S c) := by
  rw [conjSub_eq_map, map_centralizer_eq_centralizer_image S (MulAut.conj c⁻¹)]
  congr 1
  ext x
  simp [conjSet, MulAut.conj]

theorem cent_conjSub (X : Subgroup G) (S : Set G) (c : G) :
    conjSub (cent X S) c = cent (conjSub X c) (conjSet S c) := by
  rw [cent, cent, conjSub_inf, conjSub_centralizer]

theorem isCyclic_conjSub_iff (Y : Subgroup G) (c : G) :
    IsCyclic (conjSub Y c) ↔ IsCyclic Y := isCyclic_map_conj_iff Y c⁻¹

theorem isHallPiOf_conjSub (h : IsHallPiOf π Y X) (c : G) :
    IsHallPiOf π (conjSub Y c) (conjSub X c) :=
  ⟨conjSub_mono h.1 c, by rw [natCard_conjSub]; exact h.2.1,
    by rw [relIndex_conjSub]; exact h.2.2⟩

theorem sigmaCore_conjSub [Finite G] (M : Subgroup G) (c : G) :
    sigmaCore (conjSub M c) = conjSub (sigmaCore M) c :=
  sigmaCore_conj_smul M c⁻¹

theorem sigmaPrimes_conjSub [Finite G] (M : Subgroup G) (c : G) :
    sigmaPrimes (conjSub M c) = sigmaPrimes M :=
  sigmaPrimes_conj_smul M c⁻¹

theorem isCoatom_conjSub (hM : IsCoatom X) (c : G) : IsCoatom (conjSub X c) :=
  isCoatom_conj_smul hM c⁻¹

theorem kappaPrimes_conjSub_subset [Finite G] (M : Subgroup G) (c : G) :
    kappaPrimes M ⊆ kappaPrimes (conjSub M c) := by
  intro p hpmem
  have hp := prime_of_mem_kappaPrimes hpmem
  rw [mem_kappaPrimes_iff_exists_subgroup hp] at hpmem
  obtain ⟨hdvd, hσ, P, hPM, hcard, hcyc, x, hxP, hx1, hne⟩ := hpmem
  rw [mem_kappaPrimes_iff_exists_subgroup hp, natCard_conjSub, sigmaPrimes_conjSub]
  refine ⟨hdvd, hσ, conjSub P c, conjSub_mono hPM c, by rw [natCard_conjSub]; exact hcard,
    (isCyclic_conjSub_iff P c).2 hcyc, c⁻¹ * x * c, ?_, ?_, ?_⟩
  · rw [mem_conjSub]; simpa [mul_assoc] using hxP
  · simp only [ne_eq]
    intro hcon
    exact hx1 (by simpa [mul_assoc] using congrArg (fun z => c * z * c⁻¹) hcon)
  · rw [sigmaCore_conjSub, ← conjSet_singleton, ← conjSub_centralizer, ← conjSub_inf]
    exact fun hc => hne (conjSub_eq_bot_iff.1 hc)

theorem kappaPrimes_conjSub [Finite G] (M : Subgroup G) (c : G) :
    kappaPrimes (conjSub M c) = kappaPrimes M := by
  refine le_antisymm ?_ (kappaPrimes_conjSub_subset M c)
  have h := kappaPrimes_conjSub_subset (conjSub M c) c⁻¹
  rwa [conjSub_conjSub, mul_inv_cancel, conjSub_one] at h

theorem IsKappaSetup.conjSub {G : Type*} [Group G] [Fintype G] {M K A Z : Subgroup G}
    (h : IsKappaSetup G M K A Z) (c : G) :
    IsKappaSetup G (Prep03.conjSub M c) (Prep03.conjSub K c) (Prep03.conjSub A c)
      (Prep03.conjSub Z c) where
  ambient := h.ambient
  isCoatom := isCoatom_conjSub h.isCoatom c
  kappa_nonempty := by rw [kappaPrimes_conjSub]; exact h.kappa_nonempty
  isHall_K := by rw [kappaPrimes_conjSub]; exact isHallPiOf_conjSub h.isHall_K c
  A_eq := by rw [h.A_eq, cent_conjSub, sigmaCore_conjSub, coe_conjSub]
  Z_eq := by rw [h.Z_eq, conjSub_sup]

theorem IsKappaSetup.torus_blocks {G : Type*} [Group G] [Fintype G] {M K A Z : Subgroup G}
    (h : IsKappaSetup G M K A Z) :
    (Z : Set G) = (K : Set G) * (A : Set G) ∧ (∀ x ∈ K, ∀ y ∈ A, Commute x y) ∧
      IsPiSubgroup (kappaPrimes M) K ∧ IsPiSubgroup (sigmaPrimes M) A ∧
      kappaPrimes M ∩ sigmaPrimes M = ∅ := by
  have hcomm : ∀ x ∈ K, ∀ y ∈ A, Commute x y := by
    intro x hx y hy
    rw [h.A_eq] at hy
    exact mem_centralizer_iff.1 hy.2 x hx
  refine ⟨by rw [h.Z_eq]; exact coe_sup_eq_mul_of_commute hcomm, hcomm,
    isPiSubgroup_iff.2 fun r hr => h.isHall_K.2.1 r hr,
    (isPiSubgroup_sigmaCore M).of_le (by rw [h.A_eq]; exact inf_le_left),
    Set.disjoint_iff_inter_eq_empty.1 (disjoint_kappaPrimes_sigmaPrimes M)⟩

theorem exists_isHallPiOf [Finite G] (π : Set ℕ) (H : Subgroup G) [Group.IsSolvable ↥H] :
    ∃ L : Subgroup G, IsHallPiOf π L H := by
  obtain ⟨H₀, hH₀⟩ := exists_isHallSubgroup (X := ↥H) π
  have hrel : (H₀.map H.subtype).relIndex H = H₀.index := by
    rw [Subgroup.relIndex, Subgroup.subgroupOf,
      Subgroup.comap_map_eq_self_of_injective H.subtype_injective]
  refine ⟨H₀.map H.subtype, Subgroup.map_subtype_le _, ?_, ?_⟩
  · intro r hr
    rw [Subgroup.card_subtype] at hr
    exact isPiNumber_iff.1 hH₀.natCard r hr
  · intro r hr
    rw [hrel] at hr
    exact isPiNumber_iff.1 hH₀.index r hr

end CFSG.FeitThompson.Prep03

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise CFSG.FeitThompson.Prep03

variable {G : Type*} [Group G]

theorem exists_subgroup_natCard_prime_le_zpowers [Finite G] {x : G} (hx : x ≠ 1) :
    ∃ (W : Subgroup G) (q : ℕ), q.Prime ∧ Nat.card ↥W = q ∧ W ≤ zpowers x := by
  have hord : orderOf x ≠ 1 := fun h => hx (orderOf_eq_one_iff.1 h)
  obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd hord
  have hcard : q ∣ Nat.card ↥(zpowers x) := by rw [Nat.card_zpowers]; exact hqd
  obtain ⟨y, hy, hyord⟩ := exists_mem_orderOf_eq_of_dvd hq hcard
  exact ⟨zpowers y, q, hq, by rw [Nat.card_zpowers, hyord], zpowers_le.2 hy⟩

omit [Group G] in
theorem exists_mem_and_mem_of_half_lt_ncard [Finite G] {S₁ S₂ : Set G}
    (h₁ : (Nat.card G : ℚ) / 2 < (S₁.ncard : ℚ)) (h₂ : (Nat.card G : ℚ) / 2 < (S₂.ncard : ℚ)) :
    ∃ x, x ∈ S₁ ∧ x ∈ S₂ := by
  by_contra hc
  simp only [not_exists, not_and] at hc
  have hunion : (S₁ ∪ S₂).ncard = S₁.ncard + S₂.ncard :=
    Set.ncard_union_eq (Set.disjoint_left.2 hc) (Set.toFinite _) (Set.toFinite _)
  have hle : (S₁ ∪ S₂).ncard ≤ Nat.card G := by
    rw [← Set.ncard_univ]
    exact Set.ncard_le_ncard (Set.subset_univ _) (Set.toFinite _)
  have hcast : (S₁.ncard : ℚ) + (S₂.ncard : ℚ) ≤ (Nat.card G : ℚ) := by
    rw [hunion] at hle
    exact_mod_cast hle
  linarith

theorem exists_mem_and_mem_of_coe_eq_mul [Finite G] {π₁ π₂ : Set ℕ} {L B W : Subgroup G}
    (hW : (W : Set G) = (L : Set G) * (B : Set G)) (hcomm : ∀ x ∈ L, ∀ y ∈ B, Commute x y)
    (hL : IsPiSubgroup π₁ L) (hB : IsPiSubgroup π₂ B) (hd : π₁ ∩ π₂ = ∅)
    {s : G} (hs : s ∈ W) :
    ∃ l ∈ L, ∃ b ∈ B, l ∈ zpowers s ∧ b ∈ zpowers s ∧ s = l * b := by
  obtain ⟨l, hl, b, hb, hlb⟩ : s ∈ (L : Set G) * (B : Set G) := by rw [← hW]; exact hs
  have hlb' : l * b = s := hlb
  have hlpi : IsPiElement π₁ l := isPiElement_of_mem_of_isPiSubgroup hL hl
  have hbpi : IsPiElement π₂ b := isPiElement_of_mem_of_isPiSubgroup hB hb
  have hcop : (orderOf l).Coprime (orderOf b) :=
    hlpi.coprime_orderOf (orderOf_pos l).ne' (orderOf_pos b).ne' hbpi hd
  have hC : Commute l b := hcomm l hl b hb
  have h1 : piConstituent π₁ s = l := by
    rw [← hlb', piConstituent_mul_of_commute_of_coprime hC (orderOf_pos l).ne' (orderOf_pos b).ne'
      hcop, hlpi.piConstituent_eq_self (orderOf_pos l).ne',
      piConstituent_eq_one_of_inter_eq_empty (orderOf_pos b).ne' hbpi hd, mul_one]
  have h2 : piConstituent π₂ s = b := by
    rw [← hlb', piConstituent_mul_of_commute_of_coprime hC (orderOf_pos l).ne' (orderOf_pos b).ne'
      hcop, hbpi.piConstituent_eq_self (orderOf_pos b).ne',
      piConstituent_eq_one_of_inter_eq_empty (orderOf_pos l).ne' hlpi
        (by rw [Set.inter_comm]; exact hd), one_mul]
  exact ⟨l, hl, b, hb, h1 ▸ piConstituent_mem_zpowers _ _, h2 ▸ piConstituent_mem_zpowers _ _,
    hlb'.symm⟩

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

theorem FNI_kappa_global_pair_exhaustion
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_local_pair.{u})
    (h₃ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₄ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_global_pair_exhaustion.{u} := by
  have hfix := FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness h₁ h₃ h₄
  have hdens := FNI_kappa_pair_mixed_density h₂
  intro G _ _ M K A Z Mstar hMset hMstar hMstarEx hMstarUniq H hH hκH
  obtain ⟨Ms, ⟨hMsCo, hMsEx⟩, -, -, -, -, -, -, -, -, -, hKcl, -, -, -⟩ := h₂ G M K A Z hMset
  rw [hMstarUniq Ms hMsCo hMsEx] at hKcl
  have hHsolv : Group.IsSolvable ↥H := hMset.ambient.forall_isSolvable H hH.1
  obtain ⟨L, hL⟩ := exists_isHallPiOf (kappaPrimes H) H
  set B : Subgroup G := cent (sigmaCore H) (L : Set G) with hBdef
  set W : Subgroup G := L ⊔ B with hWdef
  have hHset : IsKappaSetup G H L B W := ⟨hMset.ambient, hH, hκH, hL, hBdef, hWdef⟩
  obtain ⟨x, hxT, hxQ⟩ :=
    exists_mem_and_mem_of_half_lt_ncard (G := G)
      (hdens G M K A Z hMset).2 (hdens G H L B W hHset).2
  obtain ⟨g, hg⟩ := Set.mem_iUnion.1 hxT
  obtain ⟨h, hh⟩ := Set.mem_iUnion.1 hxQ
  set t : G := g * x * g⁻¹ with htdef
  have htT : t ∈ (Z : Set G) \ ((K : Set G) ∪ (A : Set G)) := Prep03.mem_conjSet.1 hg
  set d : G := h * g⁻¹ with hddef
  refine ⟨d, ?_⟩
  set H' : Subgroup G := conjSub H d with hH'def
  set L' : Subgroup G := conjSub L d with hL'def
  set B' : Subgroup G := conjSub B d with hB'def
  set W' : Subgroup G := conjSub W d with hW'def
  have hH'set : IsKappaSetup G H' L' B' W' := hHset.conjSub d
  have htQ' : t ∈ (W' : Set G) \ ((L' : Set G) ∪ (B' : Set G)) := by
    rw [hW'def, hL'def, hB'def, coe_conjSub, coe_conjSub, coe_conjSub, ← conjSet_union,
      ← conjSet_sdiff, Prep03.mem_conjSet]
    have hdt : d * t * d⁻¹ = h * x * h⁻¹ := by simp only [hddef, htdef]; group
    rw [hdt]
    exact Prep03.mem_conjSet.1 hh
  obtain ⟨hW'mul, hW'comm, hL'pi, hB'pi, hW'd⟩ := hH'set.torus_blocks
  obtain ⟨l, hlL', b, hbB', -, hbt, hfac⟩ :=
    exists_mem_and_mem_of_coe_eq_mul hW'mul hW'comm hL'pi hB'pi hW'd htQ'.1
  have hb1 : b ≠ 1 := fun hb => htQ'.2 (Or.inl (by rw [hfac, hb, mul_one]; exact hlL'))
  have hbZ : b ∈ Z := zpowers_le.2 htT.1 hbt
  obtain ⟨hZmul, hZcomm, hKpi, hApi, hZd⟩ := hMset.torus_blocks
  obtain ⟨k₀, hk₀K, a₀, ha₀A, hk₀b, ha₀b, hbfac⟩ :=
    exists_mem_and_mem_of_coe_eq_mul hZmul hZcomm hKpi hApi hZd hbZ
  by_cases ha₀ : a₀ = 1
  ·
    right
    have hbk : b = k₀ := by rw [hbfac, ha₀, mul_one]
    obtain ⟨Xp, q, hq, hXcard, hXle⟩ := exists_subgroup_natCard_prime_le_zpowers hb1
    obtain ⟨-, hCstar, -⟩ :=
      hKcl Xp (hXle.trans (zpowers_le.2 (hbk ▸ hk₀K))) (by rw [hXcard]; exact hq)
    obtain ⟨-, hcentH, -⟩ := hfix G H' L' B' W' hH'set
    exact ((hcentH q Xp hq (hXle.trans (zpowers_le.2 hbB')) hXcard).2 Mstar hMstar hCstar).symm
  ·
    left
    have ha₀B' : a₀ ∈ B' := zpowers_le.2 hbB' ha₀b
    obtain ⟨Yp, q, hq, hYcard, hYle⟩ := exists_subgroup_natCard_prime_le_zpowers ha₀
    obtain ⟨-, hcentM, -⟩ := hfix G M K A Z hMset
    obtain ⟨hCM, -⟩ := hcentM q Yp hq (hYle.trans (zpowers_le.2 ha₀A)) hYcard
    obtain ⟨-, hcentH, -⟩ := hfix G H' L' B' W' hH'set
    exact ((hcentH q Yp hq (hYle.trans (zpowers_le.2 ha₀B')) hYcard).2
      M hMset.isCoatom hCM).symm

end CFSG.FeitThompson.Proofs
