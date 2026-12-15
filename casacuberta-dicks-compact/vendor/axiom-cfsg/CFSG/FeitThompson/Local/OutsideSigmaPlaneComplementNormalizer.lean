/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OutsideSigmaPlaneComplementNormalizer.lean`.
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
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.OutsideSigmaPlaneComplementNormality
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson

universe u

variable {G : Type*} [Group G]

theorem exists_isSylowSubgroupOf_ge_of_isPGroup [Finite G] {p : ℕ} {M Q : Subgroup G}
    (hQM : Q ≤ M) (hQ : IsPGroup p Q) :
    ∃ P : Subgroup G, _root_.CFSG.FeitThompson.IsSylowIn p M P ∧ Q ≤ P := by
  have hQ' : IsPGroup p ↥(Q.subgroupOf M) := hQ.of_equiv (subgroupOfEquivOfLe hQM).symm
  obtain ⟨S, hS⟩ := hQ'.exists_le_sylow
  refine ⟨(S : Subgroup ↥M).map M.subtype, ⟨S, rfl⟩, fun x hx => ?_⟩
  exact ⟨⟨x, hQM hx⟩, hS (show (⟨x, hQM hx⟩ : ↥M) ∈ Q.subgroupOf M from hx), rfl⟩

theorem normalizer_le_normalizer_of_eq_pow_torsion {p : ℕ} {P A : Subgroup G}
    (hA : (A : Set G) = {x ∈ (P : Set G) | x ^ p = 1}) :
    normalizer (P : Set G) ≤ normalizer (A : Set G) := by
  have hmem : ∀ x : G, x ∈ A ↔ x ∈ P ∧ x ^ p = 1 := by
    intro x; rw [← SetLike.mem_coe, hA]; exact Iff.rfl
  intro g hg
  have hgP := mem_normalizer_iff.1 hg
  rw [mem_normalizer_iff]
  intro h
  refine ⟨fun hh => ?_, fun hh => ?_⟩
  · obtain ⟨hhP, hhp⟩ := (hmem h).1 hh
    refine (hmem _).2 ⟨(hgP h).1 hhP, ?_⟩
    rw [conj_pow, hhp, mul_one, mul_inv_cancel]
  · obtain ⟨hhP, hhp⟩ := (hmem _).1 hh
    refine (hmem h).2 ⟨(hgP h).2 hhP, ?_⟩
    rw [conj_pow] at hhp
    simpa [mul_inv_eq_one] using hhp

theorem inf_normalizer_eq_bot_of_inf_centralizer_eq_bot {S A M : Subgroup G}
    (hSM : M ≤ normalizer (S : Set G)) (hAM : A ≤ M)
    (hAcomm : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x)
    (hSA : S ⊓ centralizer (A : Set G) = ⊥) :
    S ⊓ normalizer (A : Set G) = ⊥ := by
  have hAC : A ≤ centralizer (A : Set G) := fun x hx =>
    mem_centralizer_iff.2 fun y hy => hAcomm y hy x hx
  refine le_antisymm (fun s hs => ?_) bot_le
  obtain ⟨hsS, hsN⟩ := mem_inf.1 hs
  have hsC : s ∈ centralizer (A : Set G) := by
    refine mem_centralizer_iff.2 fun a ha => ?_
    have hA : s * a * s⁻¹ * a⁻¹ ∈ A :=
      mul_mem ((mem_normalizer_iff.1 hsN a).1 ha) (inv_mem ha)
    have hS : s * a * s⁻¹ * a⁻¹ ∈ S := by
      have h1 : a * s⁻¹ * a⁻¹ ∈ S := by
        have := (mem_normalizer_iff.1 (hSM (hAM ha)) s⁻¹).1 (inv_mem hsS)
        simpa [mul_assoc] using this
      have : s * (a * s⁻¹ * a⁻¹) ∈ S := mul_mem hsS h1
      simpa [mul_assoc] using this
    have h1 : s * a * s⁻¹ * a⁻¹ = 1 := mem_bot.1 (hSA ▸ mem_inf.2 ⟨hS, hAC hA⟩)
    have h2 : s * a * s⁻¹ = a := mul_inv_eq_one.1 h1
    calc a * s = (s * a * s⁻¹) * s := by rw [h2]
      _ = s * a := by group
  exact mem_bot.2 (mem_bot.1 (hSA ▸ mem_inf.2 ⟨hsS, hsC⟩))

theorem FNI_outside_sigma_plane_complement_normalizer
    (h₁ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₂ : Statements.FTS_outside_sigma_plane_structure.{u})
    (h₃ : Statements.FTS_plane_maximal_overgroups.{u}) :
    Statements.FNI_outside_sigma_plane_complement_normalizer.{u} := by
  intro G _ _ hG p M A E hAplane hE hAE
  obtain ⟨hM, hp, hpσ, hAM, hAeap⟩ := hAplane
  have hG' : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hplane : CFSG.FeitThompson.Prep08.IsPlaneAt p A :=
    ⟨isElementaryAbelian_iff_isElementaryAbelianSubgroup.2
      hAeap.isElementaryAbelianSubgroup, hAeap.natCard'⟩
  have hsemi := hE.isInternalSemidirectProduct
  have hEM : E ≤ M := hE.le
  have hnorm : E ≤ normalizer (A : Set G) :=
    FTS_outside_sigma_plane_complement_normality h₂ G hG' M A E p hM hp hpσ hAM hplane hEM
      hsemi hAE
  have hSC : sigmaCore M ⊓ centralizer (A : Set G) = ⊥ :=
    (h₂ G hG' M A p hM hp hpσ hAM hplane).2.1
  have hAcomm : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x := hAeap.isElementaryAbelianSubgroup.mul_comm
  have hSN : sigmaCore M ⊓ normalizer (A : Set G) = ⊥ :=
    inf_normalizer_eq_bot_of_inf_centralizer_eq_bot hsemi.le_normalizer hAM hAcomm hSC
  have hNM : normalizer (A : Set G) ⊓ M = E := by
    refine le_antisymm (fun x hx => ?_) (le_inf hnorm hEM)
    obtain ⟨hxN, hxM⟩ := mem_inf.1 hx
    obtain ⟨s, hs, e, he, rfl⟩ := hsemi.exists_mul hxM
    have hsN : s ∈ normalizer (A : Set G) := by
      have h : s = s * e * e⁻¹ := by group
      rw [h]
      exact mul_mem hxN (inv_mem (hnorm he))
    have hs1 : s = 1 := mem_bot.1 (hSN ▸ mem_inf.2 ⟨hs, hsN⟩)
    simpa [hs1] using he
  have hApg : IsPGroup p ↥A := IsPGroup.of_card hAeap.natCard'
  obtain ⟨P, hP, hAP⟩ := exists_isSylowSubgroupOf_ge_of_isPGroup hAM hApg
  obtain ⟨-, hPimp⟩ := (h₁ G hG p M A ⟨hM, hp, hpσ, hAM, hAeap⟩).2.2.1 P hP
  obtain ⟨hAtor, hPnot⟩ := hPimp hAP
  refine ⟨hnorm, ?_, ?_, hNM, fun hcon => hPnot ((normalizer_le_normalizer_of_eq_pow_torsion
    hAtor).trans hcon)⟩
  ·
    intro X hXE hXcard
    have hXpg : IsPGroup p ↥X := IsPGroup.of_card (n := 1) (by rw [hXcard, pow_one])
    have hsup : IsPGroup p ↥(A ⊔ X : Subgroup G) :=
      hApg.to_sup_of_normal_left' hXpg fun x hx => hnorm (hXE hx)
    obtain ⟨Q, hQ, hAXQ⟩ :=
      exists_isSylowSubgroupOf_ge_of_isPGroup (sup_le hAM (hXE.trans hEM)) hsup
    obtain ⟨-, hQimp⟩ := (h₁ G hG p M A ⟨hM, hp, hpσ, hAM, hAeap⟩).2.2.1 Q hQ
    obtain ⟨hAtorQ, -⟩ := hQimp (le_sup_left.trans hAXQ)
    intro x hx
    have hxQ : x ∈ Q := hAXQ ((le_sup_right : X ≤ A ⊔ X) hx)
    have hxp : x ^ p = 1 := by
      rw [← hXcard]
      exact orderOf_dvd_iff_pow_eq_one.1 (X.orderOf_dvd_natCard hx)
    rw [← SetLike.mem_coe, hAtorQ]
    exact ⟨hxQ, hxp⟩
  ·
    have hCM : centralizer (A : Set G) ≤ M := (h₃ G hG' M A p hM hp hAM hplane).1
    rw [← hNM]
    exact le_inf (centralizer_le_normalizer (A : Set G)) hCM

end

end CFSG.FeitThompson.Proofs
