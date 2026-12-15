/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AbelianAmbientTauTwoFitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
import CFSG.FeitThompson.Foundations.DistinctPrimeCoresCommute
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NilpotentSylowNormalCharacteristic
public import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.ControlledPlaneCentralizersPrimeCore
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.LowRankFittingDerivedNilpotent
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.OddOrder.SharedSylowNormalizedByIntersection
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib.Tactic.Monotonicity.Lemmas

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G] {p : ℕ}

theorem normalizer_le_normalizer_of_eq_pTorsion {A Q : Subgroup G}
    (hA : (A : Set G) = {x ∈ (Q : Set G) | x ^ p = 1}) :
    normalizer (Q : Set G) ≤ normalizer (A : Set G) := by
  have hmem : ∀ x : G, x ∈ A ↔ x ∈ Q ∧ x ^ p = 1 := fun x => by
    rw [← SetLike.mem_coe, hA]; exact Iff.rfl
  intro g hg
  rw [mem_normalizer_iff] at hg ⊢
  intro h
  have hiff : (g * h * g⁻¹) ^ p = 1 ↔ h ^ p = 1 := by
    rw [show (g * h * g⁻¹) ^ p = g * h ^ p * g⁻¹ from conj_pow]
    refine ⟨fun hx => ?_, fun hx => by rw [hx]; group⟩
    rw [show h ^ p = g⁻¹ * (g * h ^ p * g⁻¹) * g from by group, hx]; group
  rw [hmem, hmem, hg h, hiff]

theorem mul_comm_of_natCard_eq_pow_factorization [Finite G] (hp : p.Prime) {F Q : Subgroup G}
    (hnil : Group.IsNilpotent ↥F) (hQF : Q ≤ F)
    (hQcard : Nat.card ↥Q = p ^ (Nat.card ↥F).factorization p) (hQab : IsMulCommutative ↥Q) :
    ∀ x ∈ F, ∀ y ∈ Q, x * y = y * x := by
  have hfp : Fact p.Prime := ⟨hp⟩
  have := hnil
  have hcardQ' : Nat.card ↥(Q.subgroupOf F) = p ^ (Nat.card ↥F).factorization p := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hQF).toEquiv, hQcard]
  have hQ'normal : (Q.subgroupOf F).Normal := normal_of_natCard_eq_pow_factorization hcardQ'
  have hQ'ab : IsMulCommutative ↥(Q.subgroupOf F) :=
    isMulCommutative_subgroupOf_of_isMulCommutative hQab
  have hpeq : pCore p ↥F = Q.subgroupOf F :=
    le_antisymm
      (Subgroup.map_le_iff_le_comap.1
        (le_of_isPGroup_le_nilpotent hnil hQF hQcard (map_subtype_le _)
          ((isPGroup_pCore hp ↥F).map F.subtype)))
      (le_pCore hp hQ'normal (IsPGroup.of_card hcardQ'))
  have hcent : centralizer ((Q.subgroupOf F : Subgroup ↥F) : Set ↥F) = ⊤ := by
    refine top_le_iff.1 ?_
    rw [← fittingRaw_eq_top_of_isNilpotent ↥F, fittingRaw_eq_iSup_pCore]
    refine iSup₂_le fun q hq => ?_
    have hq' : q.Prime := hq
    rcases eq_or_ne q p with rfl | hqp
    · rw [hpeq]; exact Subgroup.le_centralizer _
    · refine (pCore_le_centralizer_pCore hp hq' (Ne.symm hqp) ↥F).trans ?_
      rw [hpeq]
  intro x hx y hy
  have hxc : (⟨x, hx⟩ : ↥F) ∈ centralizer ((Q.subgroupOf F : Subgroup ↥F) : Set ↥F) := by
    rw [hcent]; exact mem_top _
  exact (congrArg Subtype.val
    (mem_centralizer_iff.1 hxc ⟨y, hQF hy⟩ (by simpa [mem_subgroupOf] using hy))).symm

theorem FBG_abelian_ambient_tau_two_fitting
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_abelian_ambient_tau_two_fitting.{u} := by
  intro G _ _ hG M p A E P hsetup
  have hsimple := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hodd := hG.odd_natCard
  have hsolv := hG.isSolvable
  have hGosm : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G := ⟨hodd, hsimple, hna, hsolv⟩
  obtain ⟨hM, hp, hpσ, hAM, hplane, hEM, hsd, hAE, hPab, ⟨S, hS⟩, hAP⟩ := hsetup
  have hfp : Fact p.Prime := ⟨hp⟩
  have hplane' : _root_.CFSG.FeitThompson.IsElementaryAbelianPlane p A := hplane
  have hAcard : Nat.card ↥A = p ^ 2 := hplane'.natCard'
  have hAp : IsPGroup p ↥A := IsPGroup.of_card hAcard
  have hA0 : A ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hAcard
    have := Nat.one_lt_pow (n := 2) two_ne_zero hp.one_lt
    omega
  have hosp : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane p M A := ⟨hM, hp, hpσ, hAM, hplane⟩
  have hsc : _root_.CFSG.FeitThompson.IsSigmaComplement M E := ⟨hM, hsd⟩
  obtain ⟨hEN, -, hCA_E, -, -⟩ := h₂ G hGosm p M A E hosp hsc hAE
  have hAEnormal : (A.subgroupOf E).Normal := (normal_subgroupOf_iff_le_normalizer hAE).2 hEN
  have hAN : A ≤ normalizer (A : Set G) := le_normalizer
  have hANnormal : (A.subgroupOf (normalizer (A : Set G))).Normal :=
    (normal_subgroupOf_iff_le_normalizer hAN).2 le_rfl
  have hSab : IsMulCommutative ↥((S : Subgroup G)) := by rw [hS]; exact hPab
  have hFE : mixedFitting E = mixedFitting (centralizer (A : Set G)) := by
    rw [mixedFitting_eq, mixedFitting_eq]
    exact map_fittingRaw_eq_map_fittingRaw_centralizer hp S hSab hAE hAEnormal hAp hCA_E
  have hFN : mixedFitting (normalizer (A : Set G)) = mixedFitting (centralizer (A : Set G)) := by
    rw [mixedFitting_eq, mixedFitting_eq]
    exact map_fittingRaw_eq_map_fittingRaw_centralizer hp S hSab hAN hANnormal hAp
      (centralizer_le_normalizer _)
  have hFNE : mixedFitting (normalizer (A : Set G)) = mixedFitting E := hFN.trans hFE.symm
  obtain ⟨-, hrank, -⟩ := FNI_sigma_complement_prime_data h₁ G hGosm M E hsc
  have hrankE : ∀ q : ℕ, q.Prime → elementaryAbelianPRank q ↥E ≤ 2 := by
    intro q hq
    by_cases hqd : q ∣ Nat.card ↥E
    · obtain ⟨heq, hle⟩ := hrank q ⟨hq, hqd⟩
      omega
    · have := (elementaryAbelianPRank_eq_zero_iff (X := ↥E) hq).2 hqd
      omega
  have hNtop : normalizer (A : Set G) ≠ ⊤ :=
    ne_of_lt (normalizer_lt_top_of_isPGroup hna hp hA0 hAp)
  have hNsolv : Group.IsSolvable ↥(normalizer (A : Set G)) := hsolv _ hNtop
  have hNodd : Odd (Nat.card ↥(normalizer (A : Set G))) := odd_natCard_subgroup hodd _
  have hrankN : ∀ q : ℕ, q.Prime →
      elementaryAbelianPRank q ↥(fittingRaw ↥(normalizer (A : Set G))) ≤ 2 := by
    intro q hq
    have h1 : elementaryAbelianPRank q ↥(fittingRaw ↥(normalizer (A : Set G)))
        = elementaryAbelianPRank q ↥(mixedFitting (normalizer (A : Set G))) := by
      rw [mixedFitting_eq]
      exact elementaryAbelianPRank_eq_of_mulEquiv hq.one_lt
        ((fittingRaw _).equivMapOfInjective _ (normalizer (A : Set G)).subtype_injective)
    have h2 : mixedFitting (normalizer (A : Set G)) ≤ E := by
      rw [hFNE]; exact mixedFitting_le E
    calc elementaryAbelianPRank q ↥(fittingRaw ↥(normalizer (A : Set G)))
        = elementaryAbelianPRank q ↥(mixedFitting (normalizer (A : Set G))) := h1
      _ ≤ elementaryAbelianPRank q ↥E := elementaryAbelianPRank_le_of_le hq.one_lt h2
      _ ≤ 2 := hrankE q hq
  have hcommN : ⁅normalizer (A : Set G), normalizer (A : Set G)⁆ ≤ mixedFitting E := by
    have hkey := commutator_le_fittingRaw (G := ↥(normalizer (A : Set G))) hNodd hrankN
    calc ⁅normalizer (A : Set G), normalizer (A : Set G)⁆
        = (_root_.commutator ↥(normalizer (A : Set G))).map (normalizer (A : Set G)).subtype :=
          (Subgroup.map_subtype_commutator _).symm
      _ ≤ (fittingRaw ↥(normalizer (A : Set G))).map (normalizer (A : Set G)).subtype :=
          map_mono hkey
      _ = mixedFitting (normalizer (A : Set G)) := (mixedFitting_eq _).symm
      _ = mixedFitting E := hFNE
  have hPC : P ≤ centralizer (A : Set G) :=
    (Subgroup.le_centralizer P).trans (centralizer_le (SetLike.coe_subset_coe.2 hAP))
  have hPE : P ≤ E := hPC.trans hCA_E
  have hPM : P ≤ M := hPE.trans hEM
  have hPcardG : Nat.card ↥P = p ^ (Nat.card G).factorization p := by
    rw [← hS]; exact S.card_eq_multiplicity
  have hPsylM : _root_.CFSG.FeitThompson.IsSylowIn p M P :=
    (_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hp hPM).2
      (natCard_eq_pow_factorization_of_le hp hPM hPcardG)
  obtain ⟨-, -, hsyl, -⟩ := h₃ G hGosm p M A hosp
  obtain ⟨hAtors, -⟩ := (hsyl P hPsylM).2 hAP
  have hNPN : normalizer (P : Set G) ≤ normalizer (A : Set G) :=
    normalizer_le_normalizer_of_eq_pTorsion hAtors
  have hP0 : P ≠ ⊥ := fun h => hA0 (le_bot_iff.1 (h ▸ hAP))
  have hPNP : P ≤ ⁅normalizer (P : Set G), normalizer (P : Set G)⁆ := by
    let _ : Fintype G := Fintype.ofFinite G
    refine h₄ G ⟨hodd, hsimple, hna, hsolv⟩ p hp P hP0 ⟨le_top, ?_⟩
    rw [Subgroup.card_top]
    exact hPcardG
  have hcommP : ⁅normalizer (P : Set G), normalizer (P : Set G)⁆ ≤ mixedFitting E :=
    (commutator_mono hNPN hNPN).trans hcommN
  have hFnil : Group.IsNilpotent ↥(mixedFitting E) := by
    rw [mixedFitting_eq]; exact isNilpotent_map_fittingRaw E
  have hPF : P ≤ mixedFitting E := hPNP.trans hcommP
  have hcomm := mul_comm_of_natCard_eq_pow_factorization hp hFnil hPF
    (natCard_eq_pow_factorization_of_le hp hPF hPcardG) hPab
  refine ⟨hPNP, hcommP, ?_, ?_, hFNE, ?_⟩
  · intro x hx
    rw [mem_centralizer_iff]
    intro y hy
    exact (hcomm x hx y hy).symm
  · exact (centralizer_le (SetLike.coe_subset_coe.2 hAP)).trans hCA_E
  · rw [centreIn_eq]
    refine le_inf hPF fun y hy => ?_
    rw [mem_centralizer_iff]
    intro x hx
    exact hcomm x hx y hy

end

end CFSG.FeitThompson.Proofs
