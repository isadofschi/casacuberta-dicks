/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AllTypeIKernelPartition.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Set.image_congr'` takes the carrier equality (`rfl`) first.
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AllTypeICoreCentralizerControl
import CFSG.FeitThompson.Local.AllTypeIPacketCover
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedCoreFittingEnvelope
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
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.TypeISupportingGroupConfiguration
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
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
public import Mathlib.RingTheory.IntegralDomain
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson.Prep05
open CFSG.FeitThompson.Prep09 (coreFixedSet centIn)

universe u

variable {G : Type u} [Group G]

theorem isConjugateSubgroup_iff_smul {X Y : Subgroup G} :
    IsConjugateSubgroup X Y ↔ ∃ g : G, MulAut.conj g • X = Y := by
  simp only [IsConjugateSubgroup, Subgroup.pointwise_smul_def]
  exact ⟨fun ⟨g, hg⟩ => ⟨g, hg.symm⟩, fun ⟨g, hg⟩ => ⟨g, hg.symm⟩⟩

theorem isConjugateSubgroup_symm {X Y : Subgroup G} (h : IsConjugateSubgroup X Y) :
    IsConjugateSubgroup Y X := by
  obtain ⟨g, hg⟩ := isConjugateSubgroup_iff_smul.1 h
  refine isConjugateSubgroup_iff_smul.2 ⟨g⁻¹, ?_⟩
  rw [← hg, smul_smul, ← map_mul]
  simp

theorem isConjugateSubgroup_trans {X Y Z : Subgroup G} (h : IsConjugateSubgroup X Y)
    (h' : IsConjugateSubgroup Y Z) : IsConjugateSubgroup X Z := by
  obtain ⟨g, hg⟩ := isConjugateSubgroup_iff_smul.1 h
  obtain ⟨g', hg'⟩ := isConjugateSubgroup_iff_smul.1 h'
  refine isConjugateSubgroup_iff_smul.2 ⟨g' * g, ?_⟩
  rw [← hg', ← hg, smul_smul, ← map_mul]

def coatomConjSetoid (G : Type u) [Group G] : Setoid {M : Subgroup G // IsCoatom M} where
  r X Y := IsConjugateSubgroup (X : Subgroup G) (Y : Subgroup G)
  iseqv :=
    { refl := fun X => isConjugateSubgroup_refl (X : Subgroup G)
      symm := isConjugateSubgroup_symm
      trans := isConjugateSubgroup_trans }

theorem coatomConjSetoid_rel_iff {X Y : {M : Subgroup G // IsCoatom M}} :
    (coatomConjSetoid G) X Y ↔ IsConjugateSubgroup (X : Subgroup G) (Y : Subgroup G) := Iff.rfl

noncomputable def coatomRepSub (G : Type u) [Group G] [Finite G] :
    Fin (Nat.card (Quotient (coatomConjSetoid G))) → {M : Subgroup G // IsCoatom M} :=
  fun i => Quotient.out ((Finite.equivFin (Quotient (coatomConjSetoid G))).symm i)

noncomputable def coatomRep (G : Type u) [Group G] [Finite G] :
    Fin (Nat.card (Quotient (coatomConjSetoid G))) → Subgroup G :=
  fun i => (coatomRepSub G i : Subgroup G)

theorem isCoatom_coatomRep [Finite G] (i : Fin (Nat.card (Quotient (coatomConjSetoid G)))) :
    IsCoatom (coatomRep G i) := (coatomRepSub G i).2

theorem mk_coatomRepSub [Finite G] (i : Fin (Nat.card (Quotient (coatomConjSetoid G)))) :
    Quotient.mk (coatomConjSetoid G) (coatomRepSub G i) =
      (Finite.equivFin (Quotient (coatomConjSetoid G))).symm i := Quotient.out_eq _

theorem isConjugateSubgroup_coatomRep_iff [Finite G] {M : Subgroup G} (hM : IsCoatom M)
    (i : Fin (Nat.card (Quotient (coatomConjSetoid G)))) :
    IsConjugateSubgroup (coatomRep G i) M ↔
      i = (Finite.equivFin (Quotient (coatomConjSetoid G)))
        (Quotient.mk (coatomConjSetoid G) ⟨M, hM⟩) := by
  constructor
  · intro h
    have hq : Quotient.mk (coatomConjSetoid G) (coatomRepSub G i) =
        Quotient.mk (coatomConjSetoid G) ⟨M, hM⟩ := Quotient.sound h
    rw [mk_coatomRepSub] at hq
    rw [← hq]; simp
  · intro h
    have hq : Quotient.mk (coatomConjSetoid G) (coatomRepSub G i) =
        Quotient.mk (coatomConjSetoid G) ⟨M, hM⟩ := by
      rw [mk_coatomRepSub, h]; simp
    exact Quotient.exact hq

theorem existsUnique_isConjugateSubgroup_coatomRep [Finite G] {M : Subgroup G} (hM : IsCoatom M) :
    ∃! i : Fin (Nat.card (Quotient (coatomConjSetoid G))),
      IsConjugateSubgroup (coatomRep G i) M :=
  ⟨_, (isConjugateSubgroup_coatomRep_iff hM _).2 rfl,
    fun j hj => (isConjugateSubgroup_coatomRep_iff hM j).1 hj⟩

theorem coatomRep_injective [Finite G] : Function.Injective (coatomRep G) := fun i j hij =>
  (existsUnique_isConjugateSubgroup_coatomRep (isCoatom_coatomRep j)).unique
    (by rw [hij]; exact isConjugateSubgroup_refl _) (isConjugateSubgroup_refl _)

theorem existsUnique_mem_range_coatomRep [Finite G] {M : Subgroup G} (hM : IsCoatom M) :
    ∃! T, T ∈ Set.range (coatomRep G) ∧
      ∃ g : G, Subgroup.map (MulAut.conj g : G ≃* G) M = T := by
  obtain ⟨i, hi, huniq⟩ := existsUnique_isConjugateSubgroup_coatomRep hM
  refine ⟨coatomRep G i, ⟨⟨i, rfl⟩, ?_⟩, ?_⟩
  · obtain ⟨g, hg⟩ := isConjugateSubgroup_symm hi
    exact ⟨g, hg.symm⟩
  · rintro T ⟨⟨j, rfl⟩, g, hg⟩
    rw [huniq j (isConjugateSubgroup_symm ⟨g, hg.symm⟩)]

theorem zero_lt_card_quotient_coatomConjSetoid (G : Type u) [Group G] [Finite G] [Nontrivial G] :
    0 < Nat.card (Quotient (coatomConjSetoid G)) := by
  obtain ⟨M, hM, -⟩ := exists_isCoatom_ge_of_ne_top (bot_ne_top (α := Subgroup G))
  have : Nonempty (Quotient (coatomConjSetoid G)) := ⟨Quotient.mk _ ⟨M, hM⟩⟩
  exact Nat.card_pos

theorem conj_mem_sdiff_hallCoreOf {M : Subgroup G} {l : G} (hl : l ∈ M) {x : G}
    (hx : x ∈ (hallCoreOf M : Set G) \ {1}) :
    l * x * l⁻¹ ∈ (hallCoreOf M : Set G) \ {1} := by
  have hnorm := le_normalizer_hallCoreOf M hl
  rw [Subgroup.mem_set_normalizer_iff] at hnorm
  refine ⟨(hnorm x).1 hx.1, ?_⟩
  simp only [Set.mem_singleton_iff]
  intro hc
  apply hx.2
  have hx1 : x = l⁻¹ * (l * x * l⁻¹) * l := by group
  rw [hc] at hx1
  simp only [mul_one, inv_mul_cancel] at hx1
  simpa using hx1

theorem mem_coreFixedSet_of_mem_hallCoreOf {M : Subgroup G} {a : G}
    (ha : a ∈ hallCoreOf M) (ha1 : a ≠ 1) : a ∈ coreFixedSet (hallCoreOf M) M := by
  refine ⟨hallCoreOf_le M ha, ha1, fun hbot => ?_⟩
  have hself : a ∈ centIn (hallCoreOf M) {a} :=
    ⟨ha, by simp [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]⟩
  rw [hbot] at hself
  exact ha1 (by simpa using hself)

theorem mem_of_conj_mem_sdiff_hallCoreOf [Finite G] {M : Subgroup G}
    (hfus : ∀ a ∈ coreFixedSet (hallCoreOf M) M, ∀ b ∈ coreFixedSet (hallCoreOf M) M,
      (∃ g : G, g⁻¹ * a * g = b) → ∃ m ∈ M, m⁻¹ * a * m = b)
    (hcen : ∀ h ∈ (hallCoreOf M : Set G) \ {1}, centralizer ({h} : Set G) ≤ M)
    {a g : G} (ha : a ∈ (hallCoreOf M : Set G) \ {1})
    (hga : g * a * g⁻¹ ∈ (hallCoreOf M : Set G) \ {1}) : g ∈ M := by
  obtain ⟨haH, ha1⟩ := ha
  simp only [Set.mem_singleton_iff] at ha1
  have haA : a ∈ coreFixedSet (hallCoreOf M) M := mem_coreFixedSet_of_mem_hallCoreOf haH ha1
  obtain ⟨hbH, hb1⟩ := hga
  simp only [Set.mem_singleton_iff] at hb1
  have hbA : (g * a * g⁻¹) ∈ coreFixedSet (hallCoreOf M) M :=
    mem_coreFixedSet_of_mem_hallCoreOf hbH hb1
  obtain ⟨m, hm, hmeq⟩ := hfus a haA _ hbA ⟨g⁻¹, by group⟩
  have hcent : m * g ∈ centralizer ({a} : Set G) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hkey : a = (m * g) * a * (m * g)⁻¹ := by
      rw [mul_inv_rev]
      calc a = m * (m⁻¹ * a * m) * m⁻¹ := by group
        _ = m * (g * a * g⁻¹) * m⁻¹ := by rw [hmeq]
        _ = m * g * a * (g⁻¹ * m⁻¹) := by group
    calc (m * g) * a = ((m * g) * a * (m * g)⁻¹) * (m * g) := by group
      _ = a * (m * g) := by rw [← hkey]
  have hmgM : m * g ∈ M := hcen a ⟨haH, by simpa using ha1⟩ hcent
  have hg : g = m⁻¹ * (m * g) := by group
  rw [hg]
  exact mul_mem (inv_mem hm) hmgM

theorem isTIWithNormalizer_hallCoreOf_sdiff [Finite G] {M : Subgroup G}
    (hne : hallCoreOf M ≠ ⊥)
    (hfus : ∀ a ∈ coreFixedSet (hallCoreOf M) M, ∀ b ∈ coreFixedSet (hallCoreOf M) M,
      (∃ g : G, g⁻¹ * a * g = b) → ∃ m ∈ M, m⁻¹ * a * m = b)
    (hcen : ∀ h ∈ (hallCoreOf M : Set G) \ {1}, centralizer ({h} : Set G) ≤ M) :
    IsTIWithNormalizer ((hallCoreOf M : Set G) \ {1}) M := by
  obtain ⟨⟨x₀, hx₀⟩, hx₀1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hne
  have hx₀D : x₀ ∈ (hallCoreOf M : Set G) \ {1} := ⟨hx₀, by simpa using hx₀1⟩
  refine ⟨⟨x₀, hx₀D⟩, by simp, ?_, ?_⟩
  · refine le_antisymm (fun g hg => ?_) (fun l hl => ?_)
    · rw [Subgroup.mem_set_normalizer_iff] at hg
      exact mem_of_conj_mem_sdiff_hallCoreOf hfus hcen hx₀D ((hg x₀).1 hx₀D)
    · rw [Subgroup.mem_set_normalizer_iff]
      intro y
      refine ⟨fun hy => conj_mem_sdiff_hallCoreOf hl hy, fun hy => ?_⟩
      have := conj_mem_sdiff_hallCoreOf (inv_mem hl) hy
      simpa [mul_assoc] using this
  · intro g hg
    rw [Set.disjoint_left]
    rintro z hz ⟨y, hy, rfl⟩
    refine hg (mem_of_conj_mem_sdiff_hallCoreOf hfus hcen hy ?_)
    simpa [MulAut.conj] using hz

theorem conjSet_eq_image_conj (D : Set G) (g : G) : conjSet D g = MulAut.conj g⁻¹ '' D := by
  refine Set.image_congr' rfl fun x => ?_
  simp [MulAut.conj]

theorem conjSet_eq_or_disjoint {D : Set G} {L : Subgroup G} (hTI : IsTIWithNormalizer D L)
    (g h : G) : conjSet D g = conjSet D h ∨ Disjoint (conjSet D g) (conjSet D h) := by
  by_cases hgh : g * h⁻¹ ∈ L
  · left
    have hD : MulAut.conj (g * h⁻¹) '' D = D := hTI.conj_image_eq_of_mem hgh
    have hcomp : ((MulAut.conj h⁻¹ : G ≃* G) : G → G)
        = (MulAut.conj g⁻¹ : G ≃* G) ∘ (MulAut.conj (g * h⁻¹) : G ≃* G) := by
      funext x
      simp only [Function.comp_apply, MulAut.conj_apply, mul_inv_rev, inv_inv]
      group
    rw [conjSet_eq_image_conj, conjSet_eq_image_conj, hcomp, Set.image_comp, hD]
  · right
    rw [conjSet_eq_image_conj, conjSet_eq_image_conj]
    refine hTI.disjoint_conj_image_conj_image ?_
    simpa using hgh

theorem relIndex_eq_natCard_of_isInternalSemidirectProduct [Finite G] {L H E : Subgroup G}
    (h : FreeCore.IsInternalSemidirectProduct L H E) : H.relIndex L = Nat.card ↥E := by
  have hc := isComplement'_subgroupOf_of_isInternalSemidirectProduct h
  rw [Subgroup.relIndex, hc.symm.index_eq_card]
  exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe h.right_le).toEquiv

theorem coprime_natCard_hallCoreOf_complement [Finite G] {L E : Subgroup G}
    (h : FreeCore.IsInternalSemidirectProduct L (hallCoreOf L) E) :
    Nat.Coprime (Nat.card ↥(hallCoreOf L)) (Nat.card ↥E) := by
  rw [← relIndex_eq_natCard_of_isInternalSemidirectProduct h]
  exact coprime_natCard_relIndex_hallCoreOf L

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

universe u

theorem FPF_all_type_I_kernel_partition
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FPF_type_I_frobenius.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_canonical_signalizer_structure.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_sigma_prime_separation.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_core_kappa_identity.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_type_I_dade_support.{u}) :
    _root_.CFSG.FeitThompson.Statements.FPF_all_type_I_kernel_partition.{u} := by
  intro G _ _ hG hallI
  have hfin : Fintype G := Fintype.ofFinite G
  have hG05 : IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG06 : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG09 : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsimple := hG.isSimpleGroup
  have hallI06 : ∀ M ∈ _root_.CFSG.FeitThompson.Prep06.maximalSubgroups G,
      IsTypeI M := fun M hM => hallI M hM
  set L := coatomRep G
  have hLco : ∀ i, IsCoatom (L i) := fun i => isCoatom_coatomRep i
  have hsub : Set.range L ⊆
      _root_.CFSG.FeitThompson.Prep06.maximalSubgroups G := by
    rintro T ⟨i, rfl⟩; exact hLco i
  have htrans : ∀ M ∈ _root_.CFSG.FeitThompson.Prep06.maximalSubgroups G,
      ∃! T, T ∈ Set.range L ∧ ∃ g : G, Subgroup.map (MulAut.conj g : G ≃* G) M = T :=
    fun M hM => existsUnique_mem_range_coatomRep hM
  obtain ⟨-, hdisjD, hunion, hcop, -, hprime⟩ :=
    FTS_all_type_I_packet_cover h₁ h₂ h₃ h₄ h₅ h₆ G hG06 hallI06 (Set.range L) hsub htrans
  have hcc := FTS_all_type_I_core_centralizer_control h₂ h₆ G hG06 hallI06
  have hdelta : ∀ i, _root_.CFSG.FeitThompson.Prep06.sigDelta (L i)
      = conjClosure ((hallCoreOf (L i) : Set G) \ {1}) := fun i => (hcc (L i) (hLco i)).2
  have hfrob : ∀ i, ∃ E : Subgroup G, E ≤ L i ∧ E ≠ ⊥ ∧
      FreeCore.IsInternalSemidirectProduct (L i) (hallCoreOf (L i)) E ∧
      IsFixedPointFreeOn (hallCoreOf (L i)) E := fun i =>
    h₂ G hG05 (L i) (hLco i) (hallI (L i) (hLco i))
  have hSH : ∀ i, sigmaCore (L i) = hallCoreOf (L i) := fun i =>
    (h₆ G hG09 (L i) (hLco i) (hallI (L i) (hLco i))).1
  have hne : ∀ i, hallCoreOf (L i) ≠ ⊥ := fun i => hallCoreOf_ne_bot (hallI (L i) (hLco i))
  have hneD : ∀ i, ((hallCoreOf (L i) : Set G) \ {1}).Nonempty := by
    intro i
    obtain ⟨⟨x, hx⟩, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 (hne i)
    exact ⟨x, hx, by simpa using hx1⟩
  have hTI : ∀ i, IsTIWithNormalizer ((hallCoreOf (L i) : Set G) \ {1}) (L i) := fun i =>
    isTIWithNormalizer_hallCoreOf_sdiff (hne i)
      (h₆ G hG09 (L i) (hLco i) (hallI (L i) (hLco i))).2.2.1
      (fun h hh => ((hcc (L i) (hLco i)).1 h hh).1)
  have hcopH : ∀ i j, i ≠ j →
      Nat.Coprime (Nat.card ↥(hallCoreOf (L i))) (Nat.card ↥(hallCoreOf (L j))) := by
    intro i j hij
    have hne' : L i ≠ L j := fun hc => hij (coatomRep_injective hc)
    have hc := hcop (L i) ⟨i, rfl⟩ (L j) ⟨j, rfl⟩ hne'
    rwa [hSH i, hSH j] at hc
  have hk0 : 0 < Nat.card (Quotient (coatomConjSetoid G)) := by
    have : Nontrivial G := hsimple.toNontrivial
    exact zero_lt_card_quotient_coatomConjSetoid G
  have hk : 2 ≤ Nat.card (Quotient (coatomConjSetoid G)) := by
    by_contra hk2
    have hk1 : Nat.card (Quotient (coatomConjSetoid G)) = 1 := by omega
    set i₀ : Fin (Nat.card (Quotient (coatomConjSetoid G))) := ⟨0, by omega⟩
    obtain ⟨E, -, hEne, hsd, -⟩ := hfrob i₀
    obtain ⟨⟨e, he⟩, he1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hEne
    have hEcard : Nat.card ↥E ≠ 1 := fun hc => he1 (by
      have : Subsingleton ↥E := (Nat.card_eq_one_iff_unique.1 hc).1
      exact Subsingleton.elim _ _)
    obtain ⟨r, hr, hrE⟩ := Nat.exists_prime_and_dvd hEcard
    have hrG : r ∣ Nat.card G := hrE.trans (Subgroup.card_subgroup_dvd_card E)
    obtain ⟨T, ⟨j, rfl⟩, hrT⟩ := hprime r (Nat.mem_primeFactors.2 ⟨hr, hrG, Nat.card_pos.ne'⟩)
    have hji : j = i₀ := Fin.ext (by have := j.2; omega)
    rw [hji, hSH i₀] at hrT
    exact hr.one_lt.ne'
      (Nat.eq_one_of_dvd_coprimes (coprime_natCard_hallCoreOf_complement hsd) hrT hrE)
  refine ⟨_, hk, L, hLco, fun M hM => existsUnique_isConjugateSubgroup_coatomRep hM, hne,
    hfrob, hTI, hcopH, ?_, ?_, ?_⟩
  ·
    intro i g
    obtain ⟨x, hx⟩ := hneD i
    exact ⟨g⁻¹ * x * g, x, hx, rfl⟩
  ·
    intro i j g h hne'
    by_cases hij : i = j
    · subst hij
      rcases conjSet_eq_or_disjoint (hTI i) g h with heq | hd
      · exact absurd heq hne'
      · exact hd
    · have hLij : L i ≠ L j := fun hc => hij (coatomRep_injective hc)
      have hd := hdisjD (L i) ⟨i, rfl⟩ (L j) ⟨j, rfl⟩ hLij
      rw [hdelta i, hdelta j] at hd
      rw [Set.disjoint_iff_inter_eq_empty]
      refine Set.eq_empty_of_subset_empty ?_
      rw [← hd]
      exact Set.inter_subset_inter (Set.subset_iUnion _ g) (Set.subset_iUnion _ h)
  ·
    rw [← hunion, Set.biUnion_range]
    exact Set.iUnion_congr fun i => (hdelta i).symm

end

end CFSG.FeitThompson.Proofs
