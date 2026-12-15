/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaResidualRankTwoExclusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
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
import CFSG.FeitThompson.Local.KappaResidualContainedOppositeSigmaCore
import CFSG.FeitThompson.Local.MaximalIntersectionSylowNormalizerControl
import CFSG.FeitThompson.Local.MaximalInvariantSubgroupTransport
import CFSG.FeitThompson.Local.MaximalTauTwoNonemptyTypeIOrII
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonuniqueScnAuxiliaryPrime
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ResidualNormalizerSingleRankTwoPrime
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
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
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open Pointwise

universe u

variable {G : Type u} [Group G] [Finite G]

omit [Finite G] in
theorem isPlaneAt_of_mulEquiv {p : ℕ} {B : Subgroup G} {G' : Type*} [Group G'] {B' : Subgroup G'}
    (e : ↥B ≃* ↥B') (h : Prep08.IsPlaneAt p B) : Prep08.IsPlaneAt p B' := by
  obtain ⟨hea, hcard⟩ := h
  rw [isElementaryAbelian_iff] at hea
  refine ⟨isElementaryAbelian_iff.2 ⟨?_, ?_⟩, ?_⟩
  · refine IsMulCommutative.of_comm fun a b => e.symm.injective ?_
    rw [map_mul, map_mul]
    exact hea.1.is_comm.comm _ _
  · intro x hx
    have hy : (e.symm ⟨x, hx⟩ : ↥B) ^ p = 1 :=
      Subtype.ext (by simpa using hea.2 _ (e.symm ⟨x, hx⟩).2)
    have hx' : (⟨x, hx⟩ : ↥B') ^ p = 1 := by simpa using congrArg e hy
    exact congrArg (Subgroup.subtype B') hx'
  · rw [← Nat.card_congr e.toEquiv, hcard]

omit [Finite G] in
theorem isPlaneAt_map {p : ℕ} {B : Subgroup G} {G' : Type*} [Group G'] (f : G →* G')
    (hf : Function.Injective f) (h : Prep08.IsPlaneAt p B) : Prep08.IsPlaneAt p (B.map f) :=
  isPlaneAt_of_mulEquiv (B.equivMapOfInjective f hf) h

omit [Finite G] in
theorem isPlaneAt_of_mulEquiv_pi {p : ℕ} {B : Subgroup G}
    (e : ↥B ≃* (Fin 2 → Multiplicative (ZMod p))) : Prep08.IsPlaneAt p B := by
  refine ⟨isElementaryAbelian_iff.2 ⟨?_, fun x hx => ?_⟩, ?_⟩
  · exact IsMulCommutative.of_comm fun a b => e.injective (by rw [map_mul, map_mul, mul_comm])
  · exact congrArg (Subgroup.subtype B)
      (e.injective (a₁ := (⟨x, hx⟩ : ↥B) ^ p) (a₂ := 1)
        (by rw [map_pow, pow_eq_one_pi_multiplicative_zmod, map_one]))
  · rw [Nat.card_congr e.toEquiv, card_pi_multiplicative_zmod]

omit [Finite G] in
theorem nonempty_mulEquiv_of_isPlaneAt {p : ℕ} (hp : p.Prime) {B : Subgroup G}
    (h : Prep08.IsPlaneAt p B) : Nonempty (↥B ≃* (Fin 2 → Multiplicative (ZMod p))) := by
  obtain ⟨hea, hcard⟩ := h
  rw [isElementaryAbelian_iff] at hea
  have : IsMulCommutative ↥B := hea.1
  let _ : CommGroup ↥B := IsMulCommutative.instCommGroup
  exact nonempty_mulEquiv_pi_of_exponent hp (fun x => Subtype.ext (hea.2 x.1 x.2)) hcard

theorem exists_isPlaneAt_le_of_two_le_elementaryAbelianPRank {p : ℕ} (hp : p.Prime)
    {M U : Subgroup G} (hUM : U ≤ M) (hidx : ¬ p ∣ U.relIndex M)
    (hrank : 2 ≤ elementaryAbelianPRank p ↥M) :
    ∃ B : Subgroup G, B ≤ U ∧ Prep08.IsPlaneAt p B := by
  have _inst : Fact p.Prime := ⟨hp⟩
  set V : Subgroup ↥M := U.subgroupOf M with hV
  have hidxV : ¬ p ∣ V.index := hidx
  have h1 : V.index * Nat.card ↥V = Nat.card ↥M := Subgroup.index_mul_card V
  have h2 : V.index ≠ 0 := by
    intro h
    rw [h, zero_mul] at h1
    exact Nat.card_pos.ne' h1.symm
  have hfac : (Nat.card ↥V).factorization p = (Nat.card ↥M).factorization p := by
    have h3 : (V.index).factorization p = 0 := Nat.factorization_eq_zero_of_not_dvd hidxV
    have h4 := congrArg (fun n => n.factorization p) h1
    simp only [Nat.factorization_mul h2 Nat.card_pos.ne', Finsupp.add_apply, h3, zero_add] at h4
    exact h4
  obtain ⟨T, -, hTV, hTcard⟩ :=
    exists_le_natCard_eq_pow_factorization (G := ↥M) hp (H := V) (R := ⊥) bot_le IsPGroup.of_bot
  rw [hfac] at hTcard
  obtain ⟨A', ⟨e⟩⟩ := mem_elementaryAbelianRanks.1
    ((le_elementaryAbelianPRank_iff (M := ↥M) hp.one_lt).1 hrank)
  have hA'rank : 2 ≤ elementaryAbelianPRank p ↥A' :=
    le_elementaryAbelianPRank hp.one_lt
      (mem_elementaryAbelianRanks.2 ⟨⊤, ⟨Subgroup.topEquiv.trans e⟩⟩)
  have hA'p : IsPGroup p ↥A' := by
    refine IsPGroup.of_card (n := 2) ?_
    rw [Nat.card_congr e.toEquiv, card_pi_multiplicative_zmod]
  obtain ⟨g, hg⟩ := exists_le_conj_smul_of_isPGroup (P := T) hTcard hA'p
  have hTrank : 2 ≤ elementaryAbelianPRank p ↥T := by
    calc 2 ≤ elementaryAbelianPRank p ↥A' := hA'rank
      _ ≤ elementaryAbelianPRank p ↥(MulAut.conj g • T) :=
          elementaryAbelianPRank_le_of_le hp.one_lt hg
      _ = elementaryAbelianPRank p ↥T := elementaryAbelianPRank_conj_smul hp.one_lt g T
  obtain ⟨W, ⟨eW⟩⟩ := mem_elementaryAbelianRanks.1
    ((le_elementaryAbelianPRank_iff (M := ↥T) hp.one_lt).1 hTrank)
  have hWV : W.map T.subtype ≤ V := le_trans (Subgroup.map_subtype_le _) hTV
  refine ⟨((W.map T.subtype).map M.subtype), ?_, ?_⟩
  · have := Subgroup.map_mono (f := M.subtype) hWV
    rwa [hV, Subgroup.map_subgroupOf_eq_of_le hUM] at this
  · exact isPlaneAt_map M.subtype M.subtype_injective
      (isPlaneAt_map T.subtype T.subtype_injective (isPlaneAt_of_mulEquiv_pi eW))

theorem not_dvd_relIndex_of_mem_tauTwoPrimes {p : ℕ} {M U : Subgroup G}
    (hU : Prep08.IsHallOf {s : ℕ | s.Prime ∧ s ∉ sigmaPrimes M ∧ s ∉ kappaPrimes M} U M)
    (h : p ∈ tauTwoPrimes M) : ¬ p ∣ U.relIndex M := by
  obtain ⟨-, hHall⟩ := hU
  rw [isHallPiSubgroup_iff] at hHall
  intro hdvd
  refine hHall.2 p ?_ ⟨prime_of_mem_tauTwoPrimes h,
    notMem_sigmaPrimes_of_mem_tauTwoPrimes h, notMem_kappaPrimes_of_mem_tauTwoPrimes h⟩
  exact Nat.mem_primeFactors.2
    ⟨prime_of_mem_tauTwoPrimes h, hdvd, Subgroup.index_ne_zero_of_finite⟩

theorem exists_isPlaneAt_le_of_mem_tauTwoPrimes {p : ℕ} {M U : Subgroup G}
    (hU : Prep08.IsHallOf {s : ℕ | s.Prime ∧ s ∉ sigmaPrimes M ∧ s ∉ kappaPrimes M} U M)
    (h : p ∈ tauTwoPrimes M) : ∃ B : Subgroup G, B ≤ U ∧ Prep08.IsPlaneAt p B :=
  exists_isPlaneAt_le_of_two_le_elementaryAbelianPRank (prime_of_mem_tauTwoPrimes h) hU.le
    (not_dvd_relIndex_of_mem_tauTwoPrimes hU h)
    (elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes h).ge

theorem not_dvd_index_subgroupOf_of_isHallKappa {M K : Subgroup G} (hq : (Nat.card ↥K).Prime)
    (hK : Prep08.IsHallOf (kappaPrimes M) K M) : ¬ Nat.card ↥K ∣ (K.subgroupOf M).index := by
  obtain ⟨hKM, hHall⟩ := hK
  rw [isHallPiSubgroup_iff] at hHall
  have hcard : Nat.card ↥(K.subgroupOf M) = Nat.card ↥K :=
    Nat.card_congr (subgroupOfEquivOfLe hKM).toEquiv
  have hmem : Nat.card ↥K ∈ kappaPrimes M := by
    refine hHall.1 _ ?_
    rw [hcard]
    exact Nat.mem_primeFactors.2 ⟨hq, dvd_rfl, hq.ne_zero⟩
  exact fun hdvd => hHall.2 _
    (Nat.mem_primeFactors.2 ⟨hq, hdvd, Subgroup.index_ne_zero_of_finite⟩) hmem

theorem isKappaResidualPartner_of_isKappaResidualSetup {M K U A Mstar R H : Subgroup G} {r : ℕ}
    (h : Prep08.IsKappaResidualSetup M K U A Mstar R H r) :
    IsKappaResidualPartner r M K U A Mstar R H where
  config :=
    { isCoatom := h.isCoatom_M
      kappaPrimes_nonempty := h.kappa_nonempty
      isHallKappa := ⟨h.isHall_K.1, h.isHall_K.2⟩
      isHallCompl := ⟨h.isHall_U.1, h.isHall_U.2⟩
      isInternalSemidirectProduct := h.semidirect_M
      isInternalSemidirectProduct_complement := h.semidirect_UK }
  isMulCommutative_U := h.isMulCommutative_U
  centralizer_eq_bot := h.centralizer_U
  U_ne_bot := h.U_ne_bot
  A_eq := h.A_eq
  isCoatom_Mstar := h.isCoatom_Mstar
  exists_prime_order_normalizer_le := h.exists_prime_order_le_K
  prime_r := h.prime_r
  dvd_natCard_U := h.r_dvd
  isSylowSubgroupOf_R :=
    ⟨h.isSylow_R.le, (Prep08.isSylowOf_iff_natCard h.prime_r h.isSylow_R.le).1 h.isSylow_R⟩
  isCoatom_H := h.isCoatom_H
  normalizer_R_le := h.normalizer_R_le

theorem centralizer_le_of_kappa_local_pair
    (h₁ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (hG : Prep08.IsMinimalSimpleOddOrder G) {M K U A Mstar R H : Subgroup G} {r : ℕ}
    (hsetup : Prep08.IsKappaResidualSetup M K U A Mstar R H r)
    (hq : (Nat.card ↥K).Prime) :
    centralizer ((K : Subgroup G) : Set G) ≤ Mstar := by
  have _inst : Fintype G := Fintype.ofFinite G
  have hkappa : Prep03.IsKappaSetup G M K (sigmaCore M ⊓ centralizer ((K : Subgroup G) : Set G))
      (K ⊔ (sigmaCore M ⊓ centralizer ((K : Subgroup G) : Set G))) :=
    { ambient := ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative,
        hG.isSolvable_of_ne_top⟩
      isCoatom := hsetup.isCoatom_M
      kappa_nonempty := hsetup.kappa_nonempty
      isHall_K := by
        obtain ⟨hKM, hHall⟩ := hsetup.isHall_K
        rw [isHallPiSubgroup_iff] at hHall
        refine ⟨hKM, fun s hs => hHall.1 s ?_, fun s hs => hHall.2 s hs⟩
        rwa [Nat.card_congr (subgroupOfEquivOfLe hKM).toEquiv]
      A_eq := rfl
      Z_eq := rfl }
  obtain ⟨Mstar', -, huniq, -, -, -, -, -, -, -, -, hprime, -, -⟩ := h₁ G M K _ _ hkappa
  have hMstar : Mstar = Mstar' :=
    huniq Mstar hsetup.isCoatom_Mstar hsetup.exists_prime_order_le_K
  rw [hMstar]
  exact (hprime K le_rfl hq).2.1

theorem not_centralizer_le_of_kappa_residual
    (h₁ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_containing_complement_fitting.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_partner_intersection_complement.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_position.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_residual_partner_nilpotent_nonabelian_sylow.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_residual_rank_two_plane_partner_fitting.{u})
    (hG : Prep08.IsMinimalSimpleOddOrder G) {M K U A Mstar R H : Subgroup G} {r : ℕ}
    (hsetup : Prep08.IsKappaResidualSetup M K U A Mstar R H r)
    (hne : (tauTwoPrimes H).Nonempty) :
    ¬ centralizer ((U : Subgroup G) : Set G) ≤ M := by
  have hamb : IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hG4 : IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hpartner := isKappaResidualPartner_of_isKappaResidualSetup hsetup
  obtain ⟨hq, -, -, hHMstar, -, -⟩ := h₆ G hG M K U A Mstar R H r hsetup
  obtain ⟨-, hsingle, -, -⟩ :=
    FTS_residual_normalizer_single_rank_two_prime h₃ h₆ h₉ G hG M K U A Mstar R H r hsetup hne
  set q : ℕ := Nat.card ↥K with hqdef
  have hqmem : q ∈ tauTwoPrimes H := by rw [hsingle]; rfl
  obtain ⟨hmain, hexists⟩ := h₉ G hG M K U A Mstar R H r hsetup hne
  obtain ⟨B, hBle, hBplane⟩ := hexists q hqmem
  obtain ⟨-, hBK, -, -, -, -, -⟩ := hmain q hqmem B hBle hBplane
  obtain ⟨hsemiH, -⟩ := h₅ G hamb r M K U A Mstar R H hpartner
  obtain ⟨-, -, -, hQnonab, -, -, hQtop⟩ := h₈ G hG M K U A Mstar R H r hsetup hne
  have hUSH : U ≤ sigmaCore H :=
    FTS_kappa_residual_contained_opposite_sigma_core h₄ h₆ G hamb r M K U A Mstar R H hpartner
  have hplanePacket : IsOutsideSigmaPlane q H B :=
    { isCoatom := hsetup.isCoatom_H
      prime := hq
      notMem_sigmaPrimes := notMem_sigmaPrimes_of_mem_tauTwoPrimes hqmem
      le := le_trans hBle inf_le_left
      isElementaryAbelianPlane := nonempty_mulEquiv_of_isPlaneAt hq hBplane }
  have hcompl : IsSigmaComplement H (H ⊓ Mstar) :=
    { isCoatom := hsetup.isCoatom_H
      isInternalSemidirectProduct := hsemiH }
  have hnonabSylow : ∃ P : Subgroup G, IsSylowSubgroup q P ∧ ¬ IsMulCommutative ↥P := by
    refine ⟨Prep08.pCoreOfSubgroup q Mstar, ?_, hQnonab⟩
    obtain ⟨S, hS⟩ := (Prep08.isSylowOf_top_iff hq).1 hQtop
    exact ⟨S, hS⟩
  obtain ⟨A0, hA0B, hA0card, hA0cent, -, -, -, -⟩ :=
    h₂ G hG4 q H B (H ⊓ Mstar) hplanePacket hcompl hBle hnonabSylow
  have hA0K : A0 ≠ K := by
    intro hEq
    have hSHC : sigmaCore H ≤ centralizer ((K : Subgroup G) : Set G) := by
      rw [← hEq]
      exact hA0cent.ge.trans inf_le_right
    have hSHMstar : sigmaCore H ≤ Mstar :=
      hSHC.trans (centralizer_le_of_kappa_local_pair h₁ hG hsetup hq)
    have hHMstar' : H ≤ Mstar := by
      rw [← hsemiH.sup_eq]
      exact sup_le hSHMstar inf_le_right
    have hHeq : H = Mstar := by
      rcases eq_or_lt_of_le hHMstar' with h | h
      · exact h
      · exact absurd (hsetup.isCoatom_H.2 Mstar h) hsetup.isCoatom_Mstar.1
    exact hHMstar 1 (by simpa using hHeq)
  have hA0M : ¬ A0 ≤ M := by
    intro hA0M
    have hBC : B ≤ centralizer ((K : Subgroup G) : Set G) :=
      Subgroup.commutator_eq_bot_iff_le_centralizer.1 hBK
    have hA0N : A0 ≤ normalizer ((K : Subgroup G) : Set G) :=
      (hA0B.trans hBC).trans (Subgroup.centralizer_le_normalizer _)
    have hKp : IsPGroup q ↥K := IsPGroup.of_card (n := 1) (by rw [pow_one])
    have hA0p : IsPGroup q ↥A0 := IsPGroup.of_card (n := 1) (by rw [pow_one, hA0card])
    have hsupp : IsPGroup q ↥(K ⊔ A0) := IsPGroup.to_sup_of_normal_left' hKp hA0p hA0N
    have hKM : K ≤ M := hsetup.isHall_K.le
    have hidx := not_dvd_index_subgroupOf_of_isHallKappa hq hsetup.isHall_K
    have hle : K ⊔ A0 ≤ K :=
      le_of_isPGroup_of_not_dvd_index hq (sup_le hKM hA0M) hKp hsupp hidx le_sup_left
    exact hA0K (Subgroup.eq_of_le_of_card_ge (le_trans le_sup_right hle) (by rw [hA0card]))
  intro hCU
  refine hA0M (le_trans ?_ hCU)
  intro x hx
  refine mem_centralizer_iff.2 fun y hy => ?_
  have hyC : y ∈ centralizer ((A0 : Subgroup G) : Set G) := (hA0cent.ge (hUSH hy)).2
  exact (mem_centralizer_iff.1 hyC x hx).symm

theorem FTS_kappa_residual_rank_two_exclusion
    (h₁ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_containing_complement_fitting.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_partner_intersection_complement.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_position.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_residual_partner_nilpotent_nonabelian_sylow.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_residual_rank_two_plane_partner_fitting.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_rank_two_exclusion.{u} := by
  intro G _ _ hG M K U A Mstar R H r hsetup hne
  have hq : (Nat.card ↥K).Prime := (h₆ G hG M K U A Mstar R H r hsetup).1
  obtain ⟨-, hsingle, -, -⟩ :=
    FTS_residual_normalizer_single_rank_two_prime h₃ h₆ h₉ G hG M K U A Mstar R H r hsetup hne
  have hCU : ¬ centralizer ((U : Subgroup G) : Set G) ≤ M :=
    not_centralizer_le_of_kappa_residual h₁ h₂ h₃ h₄ h₅ h₆ h₈ h₉ hG hsetup hne
  refine ⟨hq, hsingle, ?_, hCU⟩
  refine Set.eq_empty_iff_forall_notMem.2 fun p hp => hCU ?_
  obtain ⟨B0, hB0U, hB0plane⟩ := exists_isPlaneAt_le_of_mem_tauTwoPrimes hsetup.isHall_U hp
  have hB0M : B0 ≤ M := hB0U.trans hsetup.isHall_U.le
  obtain ⟨hCB0, -⟩ :=
    h₇ G hG M B0 p hsetup.isCoatom_M (prime_of_mem_tauTwoPrimes hp) hB0M hB0plane
  exact le_trans (Subgroup.centralizer_le hB0U) hCB0

end

end CFSG.FeitThompson.Proofs
