/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SignalizerPacketCardinality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PacketConjugationDescription
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreConjugation
import CFSG.FeitThompson.Local.SigmaCoreNontrivial
import CFSG.FeitThompson.Local.SigmaOvergroupConjugacy
import CFSG.FeitThompson.Local.SignalizerCosetsDisjoint
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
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
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise MulAction
open _root_.CFSG.FeitThompson

variable {G : Type*} [Group G]

theorem finsum_mem_const_nsmul {α : Type*} {M : Type*} [AddCommMonoid M] {s : Set α}
    (hs : s.Finite) (c : M) : ∑ᶠ _ ∈ s, c = s.ncard • c := by
  rw [finsum_mem_eq_finite_toFinset_sum _ hs, Finset.sum_const, Set.ncard_eq_toFinset_card s hs]

theorem finsum_ncard_sep_comm {α β : Type*} [Finite α] [Finite β] (s : Set α) (t : Set β)
    (r : α → β → Prop) :
    ∑ᶠ a ∈ s, {b ∈ t | r a b}.ncard = ∑ᶠ b ∈ t, {a ∈ s | r a b}.ncard := by
  classical
  have hs : s.Finite := Set.toFinite s
  have ht : t.Finite := Set.toFinite t
  have h1 : ∀ a : α, {b ∈ t | r a b}.ncard = (ht.toFinset.bipartiteAbove r a).card := by
    intro a
    rw [← Set.ncard_coe_finset]
    congr 1
    ext b
    simp [Finset.bipartiteAbove, ht.mem_toFinset]
  have h2 : ∀ b : β, {a ∈ s | r a b}.ncard = (hs.toFinset.bipartiteBelow r b).card := by
    intro b
    rw [← Set.ncard_coe_finset]
    congr 1
    ext a
    simp [Finset.bipartiteBelow, hs.mem_toFinset]
  rw [finsum_mem_eq_finite_toFinset_sum _ hs, finsum_mem_eq_finite_toFinset_sum _ ht]
  simp only [h1, h2]
  exact Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow r

theorem conjSub_eq_conjSubgroup (Y : Subgroup G) (g : G) :
    Prep09.conjSub g Y = Prep08.conjSubgroup Y g := (rfl)

theorem conjSubgroup_conjSubgroup (Y : Subgroup G) (g h : G) :
    Prep08.conjSubgroup (Prep08.conjSubgroup Y g) h = Prep08.conjSubgroup Y (g * h) := by
  ext x
  simp only [Prep08.mem_conjSubgroup_iff]
  rw [show g * h * x * (g * h)⁻¹ = g * (h * x * h⁻¹) * g⁻¹ from by group]

theorem isCoatom_conjSubgroup {M : Subgroup G} (hM : IsCoatom M) (g : G) :
    IsCoatom (Prep08.conjSubgroup M g) := isCoatom_conj_smul hM g⁻¹

theorem natCard_sigmaCore_conjSubgroup [Finite G] (M : Subgroup G) (g : G) :
    Nat.card ↥(sigmaCore (Prep08.conjSubgroup M g)) = Nat.card ↥(sigmaCore M) := by
  rw [Prep08.conjSubgroup, sigmaCore_conj_smul]
  exact (Nat.card_congr (Subgroup.equivSMul (MulAut.conj g⁻¹) (sigmaCore M)).toEquiv).symm

@[expose]
def conjugatesOfSubgroup (M : Subgroup G) : Set (Subgroup G) :=
  {T : Subgroup G | ∃ g : G, T = Prep08.conjSubgroup M g}

theorem mem_conjugatesOfSubgroup {M T : Subgroup G} :
    T ∈ conjugatesOfSubgroup M ↔ ∃ g : G, T = Prep08.conjSubgroup M g := Iff.rfl

theorem conjSubgroup_mem_conjugatesOfSubgroup (M : Subgroup G) (g : G) :
    Prep08.conjSubgroup M g ∈ conjugatesOfSubgroup M := ⟨g, rfl⟩

theorem self_mem_conjugatesOfSubgroup (M : Subgroup G) : M ∈ conjugatesOfSubgroup M :=
  ⟨1, by rw [Prep08.conjSubgroup_one]⟩

theorem isCoatom_of_mem_conjugatesOfSubgroup {M T : Subgroup G} (hM : IsCoatom M)
    (hT : T ∈ conjugatesOfSubgroup M) : IsCoatom T := by
  obtain ⟨g, rfl⟩ := hT; exact isCoatom_conjSubgroup hM g

theorem natCard_sigmaCore_of_mem_conjugatesOfSubgroup [Finite G] {M T : Subgroup G}
    (hT : T ∈ conjugatesOfSubgroup M) :
    Nat.card ↥(sigmaCore T) = Nat.card ↥(sigmaCore M) := by
  obtain ⟨g, rfl⟩ := hT; exact natCard_sigmaCore_conjSubgroup M g

theorem conjugatesOfSubgroup_conjSubgroup (M : Subgroup G) (g : G) :
    conjugatesOfSubgroup (Prep08.conjSubgroup M g) = conjugatesOfSubgroup M := by
  ext T
  simp only [mem_conjugatesOfSubgroup, conjSubgroup_conjSubgroup]
  exact ⟨fun ⟨h, hh⟩ => ⟨g * h, hh⟩, fun ⟨h, hh⟩ => ⟨g⁻¹ * h, by rw [hh, mul_inv_cancel_left]⟩⟩

theorem conjugatesOfSubgroup_eq_of_mem {M T : Subgroup G} (hT : T ∈ conjugatesOfSubgroup M) :
    conjugatesOfSubgroup T = conjugatesOfSubgroup M := by
  obtain ⟨g, rfl⟩ := hT; exact conjugatesOfSubgroup_conjSubgroup M g

theorem ncard_conjugatesOfSubgroup [Finite G] [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    {M : Subgroup G} (hM : IsCoatom M) : (conjugatesOfSubgroup M).ncard = M.index := by
  have hstab : (MulAction.stabilizer (ConjAct G) M).comap
      (ConjAct.toConjAct : G ≃* ConjAct G).toMonoidHom = M := by
    ext g
    rw [Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAction.mem_stabilizer_iff,
      Subgroup.conjAct_pointwise_smul_iff, normalizer_coe_eq_of_isCoatom hna hM]
  have hconj : ∀ Y : Subgroup G, ∀ g : G,
      Prep08.conjSubgroup Y g = ConjAct.toConjAct g⁻¹ • Y := by
    intro Y g
    ext x
    rw [Prep08.mem_conjSubgroup_iff, Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
    simp [ConjAct.smul_def]
  have horb : conjugatesOfSubgroup M = MulAction.orbit (ConjAct G) M := by
    ext T
    refine ⟨?_, ?_⟩
    · rintro ⟨g, rfl⟩
      exact ⟨ConjAct.toConjAct g⁻¹, (hconj M g).symm⟩
    · rintro ⟨c, rfl⟩
      exact ⟨(ConjAct.ofConjAct c)⁻¹, by rw [hconj]; simp⟩
  rw [horb, ← MulAction.index_stabilizer]
  conv_rhs => rw [← hstab]
  rw [Subgroup.index_comap_of_surjective _ (ConjAct.toConjAct (G := G)).surjective]

@[expose]
def sigmaCoreSaturation (G : Type*) [Group G] [Finite G] (M : Subgroup G) : Set G :=
  ⋃ g : G, Prep08.conjSet ((sigmaCore M : Set G) \ {1}) g

theorem sigmaCoreSaturation_eq [Finite G] (M : Subgroup G) :
    sigmaCoreSaturation G M = ⋃ g : G, Prep08.conjSet ((sigmaCore M : Set G) \ {1}) g := (rfl)

theorem sigmaCoreSaturation_eq_biUnion [Finite G] (M : Subgroup G) :
    sigmaCoreSaturation G M = ⋃ T ∈ conjugatesOfSubgroup M, ((sigmaCore T : Set G) \ {1}) := by
  rw [sigmaCoreSaturation_eq]
  apply le_antisymm
  · refine Set.iUnion_subset fun g => ?_
    rw [conjSet_sdiff_one, ← coe_sigmaCore_conjSubgroup]
    exact Set.subset_biUnion_of_mem (s := conjugatesOfSubgroup M)
      (u := fun T : Subgroup G => (sigmaCore T : Set G) \ {1}) ⟨g, rfl⟩
  · refine Set.iUnion₂_subset fun T hT => ?_
    obtain ⟨g, rfl⟩ := hT
    refine Set.subset_iUnion_of_subset g ?_
    rw [conjSet_sdiff_one, ← coe_sigmaCore_conjSubgroup]

theorem mem_sigmaCoreSaturation [Finite G] {M : Subgroup G} {x : G} :
    x ∈ sigmaCoreSaturation G M ↔
      (∃ T ∈ conjugatesOfSubgroup M, x ∈ sigmaCore T) ∧ x ≠ 1 := by
  rw [sigmaCoreSaturation_eq_biUnion]
  simp only [Set.mem_iUnion, Set.mem_sdiff, Set.mem_singleton_iff, SetLike.mem_coe, exists_prop]
  aesop

theorem mem_sigmaSupport_of_mem_sigmaCoreSaturation [Finite G] {M : Subgroup G}
    (hM : IsCoatom M) {x : G} (hx : x ∈ sigmaCoreSaturation G M) : x ∈ sigmaSupport G := by
  obtain ⟨⟨T, hT, hxT⟩, hx1⟩ := mem_sigmaCoreSaturation.1 hx
  exact mem_sigmaSupport.2 ⟨T, isCoatom_of_mem_conjugatesOfSubgroup hM hT, hxT, hx1⟩

theorem sep_sigmaCoreSaturation_mem_sigmaCore [Finite G] {M T : Subgroup G}
    (hT : T ∈ conjugatesOfSubgroup M) :
    {x ∈ sigmaCoreSaturation G M | x ∈ sigmaCore T} = (sigmaCore T : Set G) \ {1} := by
  ext x
  constructor
  · rintro ⟨hx, hxT⟩
    exact ⟨hxT, (mem_sigmaCoreSaturation.1 hx).2⟩
  · rintro ⟨hxT, hx1⟩
    exact ⟨mem_sigmaCoreSaturation.2 ⟨⟨T, hT, hxT⟩, hx1⟩, hxT⟩

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep08

universe u

theorem FTS_packet_cardinality
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_canonical_signalizer_structure.{u})
    (h₃ : Statements.FTS_sigma_prime_separation.{u}) :
    Statements.FTS_packet_cardinality.{u} := by
  intro G _ _ hG M hM
  have hsimple : IsSimpleGroup G := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hamb : IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hG09 : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hfin : Fintype G := Fintype.ofFinite G
  have hG02 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hDunion, -, -, -, -⟩ := FTS_packet_conjugation_description h₂ h₃ G hG M hM
    (sigmaCoreSaturation G M) (sigmaCoreSaturation_eq M)
  have hdisj : (sigmaCoreSaturation G M).PairwiseDisjoint
      fun x : G => x • (sigmaCoreSignalizer G x : Set G) := by
    intro x hx y hy hxy
    have hx' := mem_sigmaSupport_of_mem_sigmaCoreSaturation hM hx
    have hy' := mem_sigmaSupport_of_mem_sigmaCoreSaturation hM hy
    have hd := FTS_signalizer_cosets_disjoint h₂ h₃ G hG09 x hx' y hy' hxy
    change Disjoint (x • (sigmaCoreSignalizer G x : Set G))
      (y • (sigmaCoreSignalizer G y : Set G))
    rw [Set.disjoint_iff_inter_eq_empty]
    simpa only [sigmaCoreSignalizer_eq_sigmaSignalizer] using hd
  have hcoset : ∀ x ∈ sigmaCoreSaturation G M, (x • (sigmaCoreSignalizer G x : Set G)).ncard
      = (sigmaSupportingMaximals (G := G) x).ncard := by
    intro x hx
    have hx' := mem_sigmaSupport_of_mem_sigmaCoreSaturation hM hx
    rw [Set.ncard_smul_set, sigmaCoreSignalizer_eq_sigmaSignalizer, ← Nat.card_coe_set_eq,
      SetLike.coe_sort_coe, (h₂ G hamb x hx').2.2.1, sigmaMultiplicity_eq_ncard]
  have hmult : ∀ x ∈ sigmaCoreSaturation G M, (sigmaSupportingMaximals (G := G) x).ncard
      = {T ∈ conjugatesOfSubgroup M | x ∈ sigmaCore T}.ncard := by
    intro x hx
    obtain ⟨⟨T, hT, hxT⟩, hx1⟩ := mem_sigmaCoreSaturation.1 hx
    have hTco : IsCoatom T := isCoatom_of_mem_conjugatesOfSubgroup hM hT
    have hoc := (FTS_sigma_overgroup_conjugacy h₃ G hG09 T hTco x hxT hx1).1
    congr 1
    ext N
    rw [mem_sigmaSupportingMaximals]
    constructor
    · rintro ⟨hNco, hxN⟩
      refine ⟨?_, hxN⟩
      have hNmem : N ∈ sigmaSupportingMaximals (G := G) x :=
        mem_sigmaSupportingMaximals.2 ⟨hNco, hxN⟩
      rw [hoc] at hNmem
      obtain ⟨g, rfl, -⟩ := hNmem
      rw [conjSub_eq_conjSubgroup, ← conjugatesOfSubgroup_eq_of_mem hT]
      exact ⟨g, rfl⟩
    · rintro ⟨hNc, hxN⟩
      exact ⟨isCoatom_of_mem_conjugatesOfSubgroup hM hNc, hxN⟩
  have hDcard : (sigmaPacketSupport G M).ncard
      = ∑ᶠ x ∈ sigmaCoreSaturation G M,
          {T ∈ conjugatesOfSubgroup M | x ∈ sigmaCore T}.ncard := by
    rw [hDunion, Set.Finite.ncard_biUnion (Set.toFinite _) (fun x _ => Set.toFinite _) hdisj]
    exact finsum_mem_congr rfl fun x hx => by rw [hcoset x hx, hmult x hx]
  have hswap : ∑ᶠ x ∈ sigmaCoreSaturation G M,
        {T ∈ conjugatesOfSubgroup M | x ∈ sigmaCore T}.ncard
      = ∑ᶠ T ∈ conjugatesOfSubgroup M,
          {x ∈ sigmaCoreSaturation G M | x ∈ sigmaCore T}.ncard :=
    finsum_ncard_sep_comm _ _ fun x T => x ∈ sigmaCore T
  have hcol : ∀ T ∈ conjugatesOfSubgroup M,
      {x ∈ sigmaCoreSaturation G M | x ∈ sigmaCore T}.ncard
        = Nat.card ↥(sigmaCore M) - 1 := by
    intro T hT
    rw [sep_sigmaCoreSaturation_mem_sigmaCore hT,
      Set.ncard_sdiff_singleton_of_mem (by simp), ← Nat.card_coe_set_eq, SetLike.coe_sort_coe,
      natCard_sigmaCore_of_mem_conjugatesOfSubgroup hT]
  have hcount : (sigmaPacketSupport G M).ncard = (Nat.card ↥(sigmaCore M) - 1) * M.index := by
    rw [hDcard, hswap, finsum_mem_congr rfl hcol,
      finsum_mem_const_nsmul (Set.toFinite (conjugatesOfSubgroup M)),
      ncard_conjugatesOfSubgroup hna hM, smul_eq_mul, Nat.mul_comm]
  refine ⟨hcount, Set.nonempty_of_ncard_ne_zero ?_⟩
  rw [hcount]
  have hSne : sigmaCore M ≠ ⊥ := (FBG_sigma_core_nontrivial h₁ G hG02 M hM).2
  have hS1 : 1 < Nat.card ↥(sigmaCore M) := (sigmaCore M).one_lt_card_iff_ne_bot.2 hSne
  exact Nat.mul_ne_zero (by omega) Subgroup.index_ne_zero_of_finite

end

end CFSG.FeitThompson.Proofs
