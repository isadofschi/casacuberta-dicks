/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NoncentralInvariantSylowFixedPointFreePlane.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
import CFSG.FeitThompson.Definitions.MaximalANormalizedQSubgroups
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CoprimeActionCyclicNoFixedPoint
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.ElementaryMaximalPLengthOneConstraint
import CFSG.FeitThompson.Local.ExceptionalPlaneMaximalElementaryAbelian
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.NarrowSupportedPlaneCentralizesQSubgroup
import CFSG.FeitThompson.Local.OddNoncyclicNormalPlane
import CFSG.FeitThompson.Local.OutsideSigmaNormalizerRankTwoPlane
import CFSG.FeitThompson.Local.OutsideSigmaPlaneGloballyMaximal
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

open CFSG.FeitThompson CFSG.FeitThompson
open _root_.Subgroup

universe u

variable {G : Type*} [Group G] [Finite G] {p q : ℕ}

theorem maximal_isElementaryAbelianSubgroup_of_maximal_isElementaryAbelian {X : Type*} [Group X]
    {A : Subgroup X} (h : Maximal (IsElementaryAbelian q) A) :
    Maximal (IsElementaryAbelianSubgroup q) A :=
  ⟨isElementaryAbelian_iff_isElementaryAbelianSubgroup.1 h.prop, fun _B hB hle =>
    h.le_of_ge (isElementaryAbelian_iff_isElementaryAbelianSubgroup.2 hB) hle⟩

theorem prime_dvd_natCard_of_isPGroup_of_ne_bot {H : Subgroup G} (hq : q.Prime)
    (hH : IsPGroup q H) (hne : H ≠ ⊥) : q ∣ Nat.card ↥H := by
  have := Fact.mk hq
  obtain ⟨n, hn⟩ := hH.exists_card_eq
  have hn0 : n ≠ 0 := by
    rintro rfl
    exact hne (Subgroup.card_eq_one.1 (by simpa using hn))
  rw [hn]
  exact dvd_pow_self q hn0

theorem commutator_eq_bot_of_isCyclic_of_inf_centralizer_ne_bot (hp : p.Prime) (hq : q.Prime)
    (hpq : p ≠ q) {A Q : Subgroup G} (hA : IsPGroup p A) (hQ : IsPGroup q Q) (hcyc : IsCyclic ↥Q)
    (hAQ : A ≤ normalizer (Q : Set G)) (hne : Q ⊓ centralizer (A : Set G) ≠ ⊥) :
    ⁅Q, A⁆ = ⊥ := by
  have := Fact.mk hp
  have := Fact.mk hq
  set φ : ↥A →* MulAut ↥Q := Q.normalizerMonoidHom.comp (Subgroup.inclusion hAQ) with hφ
  obtain ⟨⟨x, hx⟩, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  have hxQ : x ∈ Q := hx.1
  have hxC : x ∈ centralizer (A : Set G) := hx.2
  have hfix : ∃ y : ↥Q, y ≠ 1 ∧ ∀ a : ↥A, φ a y = y := by
    refine ⟨⟨x, hxQ⟩, by simpa using hx1, fun a => ?_⟩
    apply Subtype.ext
    rw [hφ]
    have h := Subgroup.normalizerMonoidHom_apply_apply_coe Q (Subgroup.inclusion hAQ a) ⟨x, hxQ⟩
    simp only [MonoidHom.comp_apply]
    rw [h]
    have hcomm := (Subgroup.mem_centralizer_iff.1 hxC) (a : G) a.2
    simp only [Subgroup.coe_inclusion]
    rw [hcomm]
    group
  have hφ1 := eq_one_of_exists_ne_one_fixed hpq hA hQ φ hfix
  refine Subgroup.commutator_eq_bot_iff_le_centralizer.2 fun y hy => ?_
  rw [Subgroup.mem_centralizer_iff]
  intro a ha
  have h := congrArg (fun f => ((f (⟨a, ha⟩ : ↥A)) (⟨y, hy⟩ : ↥Q) : ↥Q)) hφ1
  simp only [MonoidHom.one_apply] at h
  have h2 : (a : G) * y * (a : G)⁻¹ = y := by
    have := congrArg (fun z : ↥Q => (z : G)) h
    simpa [hφ, Subgroup.normalizerMonoidHom_apply_apply_coe] using this
  exact mul_inv_eq_iff_eq_mul.mp h2

theorem exists_le_isElementaryAbelian_natCard_eq_sq_of_not_isCyclic (hq : q.Prime) (hqodd : Odd q)
    {Q : Subgroup G} (hQ : IsPGroup q Q) (hnc : ¬ IsCyclic ↥Q) :
    ∃ B : Subgroup G, B ≤ Q ∧ IsElementaryAbelian q B ∧ Nat.card ↥B = q ^ 2 := by
  have hnc' : ¬ IsCyclic ↥(⊤ : Subgroup ↥Q) := fun h =>
    hnc (isCyclic_of_surjective (⊤ : Subgroup ↥Q).subtype fun x => ⟨⟨x, trivial⟩, rfl⟩)
  obtain ⟨E, -, -, ⟨f⟩⟩ :=
    exists_normal_le_mulEquiv_pi_of_not_isCyclic hq hqodd hQ (⊤ : Subgroup ↥Q) hnc'
  refine ⟨E.map Q.subtype, Subgroup.map_subtype_le _,
    (isElementaryAbelian_of_nonempty_mulEquiv_pi ⟨f⟩).map_subtype, ?_⟩
  rw [Nat.card_congr (E.equivMapOfInjective Q.subtype Q.subtype_injective).symm.toEquiv,
    Nat.card_congr f.toEquiv, card_pi_multiplicative_zmod]

theorem FTS_exceptional_noncentral_sylow_fixed_free
    (h₁ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_exceptional_noncentral_sylow_fixed_free.{u} := by
  intro G _ _ hG p M A₀ A P hc q hq hqp hqσ Q hQM hAQ hQA
  by_contra hCne
  have : IsSimpleGroup G := hG.isSimpleGroup
  have hodd := hG.odd_natCard
  have hp : p.Prime := hc.prime
  have hAcard : Nat.card ↥A = p ^ 2 := hc.isElementaryAbelianPlane.natCard hp.ne_zero
  have hAea : IsElementaryAbelian p A := by
    obtain ⟨e⟩ := hc.isElementaryAbelianPlane
    exact isElementaryAbelian_of_nonempty_mulEquiv_pi ⟨e⟩
  have hApg : IsPGroup p A := IsPGroup.of_card hAcard
  have hQpg : IsPGroup q Q := IsPGroup.of_card hQM.2
  have hQne : Q ≠ ⊥ := fun h => hCne (by rw [h]; exact bot_inf_eq _)
  have hqodd : Odd q :=
    Odd.of_dvd_nat hodd
      ((prime_dvd_natCard_of_isPGroup_of_ne_bot hq hQpg hQne).trans
        (Subgroup.card_subgroup_dvd_card Q))
  have hQnc : ¬ IsCyclic ↥Q := fun hcyc =>
    hQA (commutator_eq_bot_of_isCyclic_of_inf_centralizer_ne_bot hp hq (Ne.symm hqp) hApg hQpg
      hcyc hAQ hCne)
  obtain ⟨B, hBQ, hBea, hBcard⟩ :=
    exists_le_isElementaryAbelian_natCard_eq_sq_of_not_isCyclic hq hqodd hQpg hQnc
  have hBmax : Maximal (IsElementaryAbelian q) B :=
    maximal_isElementaryAbelian_of_plane_of_notMem_sigmaPrimes hq hG.not_isMulCommutative hodd
      hG.isSolvable hc.isCoatom (hBQ.trans hQM.1) hqσ hBea hBcard
  obtain ⟨-, -, -, hAmax0⟩ :=
    exceptional_maximal_plane (M := M) (A₀ := A₀) (A := A) (P := P) hG.not_isMulCommutative hodd
      hG.isSolvable hc.isCoatom hp hc.notMem_sigmaPrimes hc.natCard_A₀ hc.le_of_A₀ hc.le_of_A
      hc.le_of_P hc.isSylowSubgroupOf.2 hAea hAcard hc.normalizer_le
  have hAmax : Maximal (IsElementaryAbelian p) A :=
    ⟨hAea, fun E hE hAE => by
      by_contra hEA
      exact hAmax0 E hE (lt_of_le_not_ge hAE hEA)⟩
  obtain ⟨Qstar, hQstar, hQQstar⟩ := exists_mem_maximalNormalizedPSubgroups_ge hQpg hAQ
  have hBsub : Maximal (IsElementaryAbelianSubgroup q) (B.subgroupOf Qstar) :=
    maximal_isElementaryAbelianSubgroup_subgroupOf
      (maximal_isElementaryAbelianSubgroup_of_maximal_isElementaryAbelian hBmax)
      (hBQ.trans hQQstar)
  have hBsubcard : Nat.card ↥(B.subgroupOf Qstar) = q ^ 2 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe (hBQ.trans hQQstar)).toEquiv, hBcard]
  have hqC : q ∣ Nat.card ↥(centralizer (A : Set G)) :=
    (prime_dvd_natCard_of_isPGroup_of_ne_bot hq (hQpg.to_le inf_le_left) hCne).trans
      (Subgroup.card_dvd_of_le inf_le_right)
  have hGmin : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hodd, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨P', hAP', -, -, hcomm⟩ :=
    FTS_supported_plane_narrow_centralization h₁ h₂ G hGmin p q hp hq (Ne.symm hqp) A
      ⟨maximal_isElementaryAbelianSubgroup_of_maximal_isElementaryAbelian hAmax, hAcard⟩
      Qstar (isPGroup_of_mem hQstar) (le_normalizer_of_mem hQstar) hQstar hqC
      (Or.inr ⟨B.subgroupOf Qstar, hBsub, hBsubcard⟩)
  exact hQA (le_bot_iff.1 ((Subgroup.commutator_mono hQQstar hAP').trans
    (le_of_eq (by rw [Subgroup.commutator_comm]; exact hcomm))))

end

end CFSG.FeitThompson.Proofs
