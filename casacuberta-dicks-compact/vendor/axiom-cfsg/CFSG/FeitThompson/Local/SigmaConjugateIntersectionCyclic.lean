/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaConjugateIntersectionCyclic.lean`.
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
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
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
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NoncyclicSigmaNormalizer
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
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup
  Pointwise

universe u

variable {G : Type u} [Group G] {p q : ℕ}

theorem exists_le_natCard_eq_of_prime_dvd [Finite G] {Y : Subgroup G} (hq : q.Prime)
    (hd : q ∣ Nat.card ↥Y) : ∃ P : Subgroup G, P ≤ Y ∧ Nat.card ↥P = q := by
  have := Fact.mk hq
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := ↥Y) q hd
  refine ⟨Subgroup.map Y.subtype (Subgroup.zpowers x), Subgroup.map_subtype_le _, ?_⟩
  rw [Subgroup.card_map_of_injective Y.subtype_injective, Nat.card_zpowers, hx]

theorem mem_sigmaPrimes_of_isPGroup_le_sigmaCore [Finite G] {M P : Subgroup G} (hq : q.Prime)
    (hP : P ≠ ⊥) (hPq : IsPGroup q ↥P) (hPS : P ≤ sigmaCore M) : q ∈ sigmaPrimes M := by
  have := Fact.mk hq
  have hd : q ∣ Nat.card ↥P := by
    rcases hPq.card_eq_or_dvd with h | h
    · exact absurd (Subgroup.card_eq_one.1 h) hP
    · exact h
  exact (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M)) q
    (Nat.mem_primeFactors.2 ⟨hq, hd.trans (Subgroup.card_dvd_of_le hPS), Nat.card_pos.ne'⟩)

theorem isMinimalSimpleOddOrder_of [Finite G] (hG : IsOddOrderMinimalSimple G) :
    Prep08.IsMinimalSimpleOddOrder G where
  isSimpleGroup := hG.isSimpleGroup
  not_isMulCommutative := hG.not_isMulCommutative
  odd_natCard := hG.odd_natCard
  isSolvable_of_ne_top := hG.isSolvable_of_ne_top

theorem isMinimalOddSimple_of [Finite G] (hG : IsOddOrderMinimalSimple G) :
    Prep06.IsMinimalOddSimple G where
  odd := hG.odd_natCard
  simple := hG.isSimpleGroup
  nonabelian := hG.not_isMulCommutative
  solvable := hG.isSolvable_of_ne_top

theorem not_centralizer_le_of_isPGroup_le_sigmaCore_inf_conj [Finite G]
    (hG : IsOddOrderMinimalSimple G) {M : Subgroup G} (hM : IsCoatom M) {g : G} (hg : g ∉ M)
    {P : Subgroup G} (hp : p.Prime) (hPbot : P ≠ ⊥) (hPp : IsPGroup p ↥P)
    (hPX : P ≤ sigmaCore M ⊓ conjSubgroup M g) : ¬ centralizer (P : Set G) ≤ M := by
  intro hCM
  have := hG.isSimpleGroup
  have hPS : P ≤ sigmaCore M := hPX.trans inf_le_left
  have hpσ : p ∈ sigmaPrimes M := mem_sigmaPrimes_of_isPGroup_le_sigmaCore hp hPbot hPp hPS
  have hPM : P ≤ MulAut.conj (1 : G) • M := by
    simpa using hPS.trans (sigmaCore_le M)
  have hPMg : P ≤ MulAut.conj g⁻¹ • M := by
    rw [conj_smul_eq_map_conj]
    exact hPX.trans inf_le_right
  obtain ⟨c, hc, hconj⟩ := exists_mem_centralizer_conj_smul_of_mem_sigmaPrimes
    hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hM hpσ hPp hPM hPMg
  have hcM : MulAut.conj c • M = M :=
    mem_normalizer_iff_conj_smul_eq.1 (Subgroup.le_normalizer (hCM hc))
  rw [map_one, one_smul, hcM] at hconj
  exact hg (inv_mem_iff.1 (normalizer_coe_eq_of_isCoatom hG.not_isMulCommutative hM ▸
    mem_normalizer_iff_conj_smul_eq.2 hconj.symm))

theorem isCyclic_of_isPGroup_le_sigmaCore_inf_conj [Finite G]
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u}) (hG : IsOddOrderMinimalSimple G)
    {M : Subgroup G} (hM : IsCoatom M) {g : G} (hg : g ∉ M) {P : Subgroup G} (hp : p.Prime)
    (hPp : IsPGroup p ↥P) (hPX : P ≤ sigmaCore M ⊓ conjSubgroup M g) : IsCyclic ↥P := by
  by_cases hPbot : P = ⊥
  · subst hPbot; infer_instance
  by_contra hnc
  have hPS : P ≤ sigmaCore M := hPX.trans inf_le_left
  have hpσ : p ∈ sigmaPrimes M := mem_sigmaPrimes_of_isPGroup_le_sigmaCore hp hPbot hPp hPS
  have hnorm : normalizer ((P : Subgroup G) : Set G) ≤ M :=
    FTS_noncyclic_sigma_normalizer h₂ G (isMinimalSimpleOddOrder_of hG) M P p hM hpσ
      (hPS.trans (sigmaCore_le M)) hPp hnc
  exact not_centralizer_le_of_isPGroup_le_sigmaCore_inf_conj hG hM hg hp hPbot hPp hPX
    ((Subgroup.centralizer_le_normalizer _).trans hnorm)

theorem not_line_of_beta_or_le_derived [Finite G]
    (h₁ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (hG : IsOddOrderMinimalSimple G) {M : Subgroup G} (hM : IsCoatom M) {g : G} (hg : g ∉ M)
    {P : Subgroup G} (hp : p.Prime) (hcard : Nat.card ↥P = p)
    (hPX : P ≤ sigmaCore M ⊓ conjSubgroup M g)
    (hor : p ∈ betaPrimes ↥M ∨ P ≤ ⁅sigmaCore M, sigmaCore M⁆) : False := by
  have : Fintype G := Fintype.ofFinite G
  have hPp : IsPGroup p ↥P := IsPGroup.of_card (n := 1) (by simpa using hcard)
  have hPbot : P ≠ ⊥ := fun h => by
    rw [h, Subgroup.card_bot] at hcard; exact hp.one_lt.ne hcard
  have huniq := (h₁ G (isMinimalOddSimple_of hG) M P hM p hp
    ((hPX.trans inf_le_left).trans (sigmaCore_le M)) hcard hor).1
  exact not_centralizer_le_of_isPGroup_le_sigmaCore_inf_conj hG hM hg hp hPbot hPp hPX huniq.le

theorem inf_commutator_sigmaCore_eq_bot [Finite G]
    (h₁ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (hG : IsOddOrderMinimalSimple G) {M : Subgroup G} (hM : IsCoatom M) {g : G} (hg : g ∉ M) :
    (sigmaCore M ⊓ conjSubgroup M g) ⊓ (⁅sigmaCore M, sigmaCore M⁆ : Subgroup G) = ⊥ := by
  by_contra hne
  obtain ⟨r, hrp, hrd⟩ :=
    (Nat.card ↥((sigmaCore M ⊓ conjSubgroup M g) ⊓
      (⁅sigmaCore M, sigmaCore M⁆ : Subgroup G))).exists_prime_and_dvd
      (fun h => hne (Subgroup.card_eq_one.1 h))
  obtain ⟨P, hPle, hPcard⟩ := exists_le_natCard_eq_of_prime_dvd hrp hrd
  exact not_line_of_beta_or_le_derived h₁ hG hM hg hrp hPcard (hPle.trans inf_le_left)
    (Or.inr (hPle.trans inf_le_right))

theorem notMem_betaPrimes_of_mem_primeFactors [Finite G]
    (h₁ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (hG : IsOddOrderMinimalSimple G) {M : Subgroup G} (hM : IsCoatom M) {g : G} (hg : g ∉ M) :
    ∀ r ∈ (Nat.card ↥(sigmaCore M ⊓ conjSubgroup M g)).primeFactors, r ∉ betaPrimes ↥M := by
  intro r hr hbeta
  obtain ⟨hrp, hrd, -⟩ := Nat.mem_primeFactors.1 hr
  obtain ⟨P, hPle, hPcard⟩ := exists_le_natCard_eq_of_prime_dvd hrp hrd
  exact not_line_of_beta_or_le_derived h₁ hG hM hg hrp hPcard hPle (Or.inl hbeta)

theorem isCyclic_sigmaCore_inf_conj [Finite G]
    (h₁ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u}) (hG : IsOddOrderMinimalSimple G)
    {M : Subgroup G} (hM : IsCoatom M) {g : G} (hg : g ∉ M) :
    IsCyclic ↥(sigmaCore M ⊓ conjSubgroup M g) := by
  set X : Subgroup G := sigmaCore M ⊓ conjSubgroup M g with hXdef
  have hcomm : IsMulCommutative ↥X := by
    rw [← Subgroup.commutator_self_eq_bot_iff]
    refine le_bot_iff.1 ?_
    have h1 : (⁅X, X⁆ : Subgroup G) ≤ X ⊓ ⁅sigmaCore M, sigmaCore M⁆ :=
      le_inf (Subgroup.commutator_le_self X)
        (Subgroup.commutator_mono inf_le_left inf_le_left)
    exact h1.trans (le_of_eq (inf_commutator_sigmaCore_eq_bot h₁ hG hM hg))
  have hz : IsZGroup ↥X := by
    rw [isZGroup_iff]
    intro r hr Q
    have hmap : IsCyclic ↥((Q : Subgroup ↥X).map X.subtype) :=
      isCyclic_of_isPGroup_le_sigmaCore_inf_conj h₂ hG hM hg hr
        ((Q.isPGroup).map X.subtype) (hXdef ▸ Subgroup.map_subtype_le _)
    exact isCyclic_of_surjective
      ((Q : Subgroup ↥X).equivMapOfInjective X.subtype X.subtype_injective).symm.toMonoidHom
      (MulEquiv.surjective _)
  have hnil : Group.IsNilpotent ↥X := isNilpotent_of_isMulCommutative ↥X
  exact IsZGroup.instIsCyclicOfFiniteOfIsNilpotent

theorem FBG_sigma_conjugate_intersection_cyclic
    (h₁ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u}) :
    Statements.FBG_sigma_conjugate_intersection_cyclic.{u} := by
  intro G _ _ hG M hM g hg X hXeq
  subst hXeq
  exact ⟨isCyclic_sigmaCore_inf_conj h₁ h₂ hG hM hg,
    notMem_betaPrimes_of_mem_primeFactors h₁ hG hM hg,
    inf_commutator_sigmaCore_eq_bot h₁ hG hM hg⟩

end

end CFSG.FeitThompson.Proofs
