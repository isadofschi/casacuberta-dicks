/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaCandidateNontrivialResidual.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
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
import CFSG.FeitThompson.Local.KappaCandidateMixedSupportCardinality
import CFSG.FeitThompson.Local.KappaDerivedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SignalizerPacketCardinality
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise
open _root_.CFSG.FeitThompson

variable {G : Type*} [Group G]

theorem two_mul_natCard_le_natCard_of_lt [Finite G] {Y X : Subgroup G} (h : Y < X) :
    2 * Nat.card ↥Y ≤ Nat.card ↥X := by
  obtain ⟨c, hc⟩ := Subgroup.card_dvd_of_le h.le
  have hlt : Nat.card ↥Y < Nat.card ↥X :=
    Set.Finite.card_lt_card (Set.toFinite _) (by exact_mod_cast h)
  have hpos : 0 < Nat.card ↥Y := Nat.card_pos
  have hc2 : 2 ≤ c := by
    rcases Nat.lt_or_ge c 2 with hcl | hcl
    · interval_cases c <;> omega
    · exact hcl
  calc 2 * Nat.card ↥Y = Nat.card ↥Y * 2 := by ring
    _ ≤ Nat.card ↥Y * c := Nat.mul_le_mul_left _ hc2
    _ = Nat.card ↥X := hc.symm

theorem residual_measure_contradiction {α : Type*} {F : Finset α} {kf ff : α → ℚ} {g z c : ℚ}
    (hg : 0 < g) (hz : 0 < z) (hn : 2 ≤ (F.card : ℚ))
    (hf : ∀ V ∈ F, g / kf V - g / (2 * z) ≤ ff V)
    (hc : c = g * (1 + ((F.card : ℚ) - 1) / z - ∑ V ∈ F, 1 / kf V))
    (htot : c + ∑ V ∈ F, ff V ≤ g - 1) : False := by
  have h1 : ∑ V ∈ F, (g / kf V - g / (2 * z)) ≤ ∑ V ∈ F, ff V := Finset.sum_le_sum hf
  have h2 : ∑ V ∈ F, (g / kf V - g / (2 * z))
      = g * (∑ V ∈ F, 1 / kf V) - (F.card : ℚ) * (g / (2 * z)) := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, Finset.mul_sum]
    congr 1
    exact Finset.sum_congr rfl fun V _ => by rw [mul_one_div]
  have key : g * (1 + ((F.card : ℚ) - 1) / z - ∑ V ∈ F, 1 / kf V)
      + (g * (∑ V ∈ F, 1 / kf V) - (F.card : ℚ) * (g / (2 * z)))
      = g + g * ((F.card : ℚ) - 2) / (2 * z) := by
    field_simp
    ring
  have hnn : 0 ≤ g * ((F.card : ℚ) - 2) / (2 * z) := by
    apply div_nonneg
    · nlinarith
    · positivity
  rw [h2] at h1
  rw [hc] at htot
  linarith

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep03

universe u

theorem FNI_kappa_candidate_has_nontrivial_residual
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_candidate_family_common_factors.{u})
    (h₃ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FTS_canonical_signalizer_structure.{u})
    (h₆ : Statements.FTS_sigma_prime_separation.{u})
    (h₇ : Statements.FTS_signalizer_unique_supporting_maximum.{u})
    (h₈ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_candidate_has_nontrivial_residual.{u} := by
  classical
  intro G _ _ M K A Z I KT hs
  have hamb : Prep03.IsAmbient G := hs.base.ambient
  have hmin08 : Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.odd_natCard, hamb.forall_isSolvable⟩
  obtain ⟨-, hn2, hmain, -⟩ := h₂ G M K A Z I hs.base hs.I_eq
  obtain ⟨hknonempty, hb, -⟩ := hmain KT hs.KT_self hs.KT_hall
  have hcoatom : ∀ V ∈ I, IsCoatom V := by
    intro V hV
    rw [hs.I_eq] at hV
    rcases hV with h | h
    · rw [h]; exact hs.base.isCoatom
    · exact h.1
  have hhall : ∀ V ∈ I, IsHallPiOf (kappaPrimes V) (KT V) V := by
    intro V hV
    by_cases hVM : V = M
    · subst hVM; rw [hs.KT_self]; exact hs.base.isHall_K
    · exact (hs.KT_hall V hV hVM).1
  obtain ⟨hcard, -, -, hdisjTD, hdisjDD, h1TG, h1D⟩ :=
    FNI_kappa_candidate_mixed_support_cardinality h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ G M K A Z I KT hs
  by_contra hcon
  have hfac : ∀ V ∈ I, Nat.card ↥V = Nat.card ↥(sigmaCore V) * Nat.card ↥(KT V) := by
    intro V hV
    obtain ⟨-, U, E₁, -, -, hsd1, hsd2, -⟩ :=
      h₄ G hamb V (KT V) (hcoatom V hV) (hknonempty V hV) (hhall V hV)
    have hU : U = ⊥ := by
      by_contra hUb
      exact hcon ⟨V, hV, U, hUb, hsd1, hsd2⟩
    subst hU
    rw [bot_sup_eq] at hsd1
    exact natCard_of_isSemidirect hsd1
  have hpk : ∀ V ∈ I, (sigmaDelta V).ncard = (Nat.card ↥(sigmaCore V) - 1) * V.index := by
    intro V hV
    rw [sigmaDelta_eq_sigmaPacketSupport]
    exact (FTS_packet_cardinality h₁ h₅ h₆ G hmin08 V (hcoatom V hV)).1
  have hzpos : (0 : ℚ) < (Nat.card ↥Z : ℚ) := by exact_mod_cast Nat.card_pos (α := ↥Z)
  have hGpos : (0 : ℚ) < (Nat.card G : ℚ) := by exact_mod_cast Nat.card_pos (α := G)
  have hbound : ∀ V ∈ I, (Nat.card G : ℚ) / (Nat.card ↥(KT V) : ℚ)
      - (Nat.card G : ℚ) / (2 * (Nat.card ↥Z : ℚ)) ≤ ((sigmaDelta V).ncard : ℚ) := by
    intro V hV
    have hZV : Z < V := (hb V hV).2.2.2.1
    have h2z : 2 * Nat.card ↥Z ≤ Nat.card ↥V := two_mul_natCard_le_natCard_of_lt hZV
    have hsk : Nat.card ↥V = Nat.card ↥(sigmaCore V) * Nat.card ↥(KT V) := hfac V hV
    have hidx : Nat.card ↥V * V.index = Nat.card G := Subgroup.card_mul_index V
    have hs1 : 1 ≤ Nat.card ↥(sigmaCore V) := Nat.card_pos
    have hkpos : (0 : ℚ) < (Nat.card ↥(KT V) : ℚ) := by
      exact_mod_cast Nat.card_pos (α := ↥(KT V))
    have hidxpos : (0 : ℚ) ≤ (V.index : ℚ) := by positivity
    have hGeq : (Nat.card G : ℚ)
        = (Nat.card ↥(sigmaCore V) : ℚ) * (Nat.card ↥(KT V) : ℚ) * (V.index : ℚ) := by
      rw [← hidx, hsk]; push_cast; ring
    have hGk : (Nat.card G : ℚ) / (Nat.card ↥(KT V) : ℚ)
        = (Nat.card ↥(sigmaCore V) : ℚ) * (V.index : ℚ) := by
      rw [hGeq]; field_simp
    have hidxle : (V.index : ℚ) ≤ (Nat.card G : ℚ) / (2 * (Nat.card ↥Z : ℚ)) := by
      rw [le_div_iff₀ (by linarith)]
      have h2zQ : (2 : ℚ) * (Nat.card ↥Z : ℚ) ≤ (Nat.card ↥V : ℚ) := by exact_mod_cast h2z
      have hmul : (V.index : ℚ) * (Nat.card ↥V : ℚ) = (Nat.card G : ℚ) := by
        rw [← hidx]; push_cast; ring
      nlinarith [hidxpos]
    rw [hpk V hV]
    have hcast : (((Nat.card ↥(sigmaCore V) - 1) * V.index : ℕ) : ℚ)
        = ((Nat.card ↥(sigmaCore V) : ℚ) - 1) * (V.index : ℚ) := by
      push_cast [Nat.cast_sub hs1]
      ring
    rw [hcast, hGk]
    have hexp : ((Nat.card ↥(sigmaCore V) : ℚ) - 1) * (V.index : ℚ)
        = (Nat.card ↥(sigmaCore V) : ℚ) * (V.index : ℚ) - (V.index : ℚ) := by ring
    rw [hexp]
    linarith
  have hI : I.Finite := Set.toFinite I
  have hpd : I.PairwiseDisjoint sigmaDelta := fun V hV V' hV' hne => hdisjDD V hV V' hV' hne
  have hDunion : (⋃ V ∈ I, sigmaDelta V).ncard = ∑ᶠ V ∈ I, (sigmaDelta V).ncard :=
    hI.ncard_biUnion (fun i _ => Set.toFinite _) hpd
  have hdisjTot : Disjoint (Prep03.sat (mixedTorusSet Z I KT)) (⋃ V ∈ I, sigmaDelta V) := by
    rw [Set.disjoint_iUnion₂_right]
    intro V hV
    exact hdisjTD V hV
  have hsub : (Prep03.sat (mixedTorusSet Z I KT)) ∪ (⋃ V ∈ I, sigmaDelta V) ⊆ ({1} : Set G)ᶜ := by
    intro x hx
    simp only [Set.mem_compl_iff, Set.mem_singleton_iff]
    rintro rfl
    rcases hx with hx | hx
    · exact h1TG hx
    · obtain ⟨V, hV, hxV⟩ := Set.mem_iUnion₂.1 hx
      exact h1D V hV hxV
  have hcompl : (({1} : Set G)ᶜ).ncard = Nat.card G - 1 := by
    have h := Set.ncard_add_ncard_compl ({1} : Set G)
    rw [Set.ncard_singleton] at h
    omega
  have hle : (Prep03.sat (mixedTorusSet Z I KT)).ncard + (⋃ V ∈ I, sigmaDelta V).ncard
      ≤ Nat.card G - 1 := by
    rw [← Set.ncard_union_eq hdisjTot (Set.toFinite _) (Set.toFinite _), ← hcompl]
    exact Set.ncard_le_ncard hsub (Set.toFinite _)
  have hFcard : (hI.toFinset.card : ℚ) = (I.ncard : ℚ) := by
    rw [Set.ncard_eq_toFinset_card _ hI]
  refine residual_measure_contradiction (F := hI.toFinset)
    (kf := fun V => (Nat.card ↥(KT V) : ℚ)) (ff := fun V => ((sigmaDelta V).ncard : ℚ))
    (g := (Nat.card G : ℚ)) (z := (Nat.card ↥Z : ℚ))
    (c := ((Prep03.sat (mixedTorusSet Z I KT)).ncard : ℚ)) hGpos hzpos ?_ ?_ ?_ ?_
  · rw [hFcard]; exact_mod_cast hn2
  · intro V hV; exact hbound V (hI.mem_toFinset.1 hV)
  · rw [hFcard, hcard, finsum_mem_eq_finite_toFinset_sum _ hI]
  · have hsum : ∑ V ∈ hI.toFinset, ((sigmaDelta V).ncard : ℚ)
        = ((⋃ V ∈ I, sigmaDelta V).ncard : ℚ) := by
      rw [hDunion, finsum_mem_eq_finite_toFinset_sum _ hI]
      push_cast
      rfl
    rw [hsum]
    have hN1 : 1 ≤ Nat.card G := Nat.card_pos
    have hnat : (Prep03.sat (mixedTorusSet Z I KT)).ncard + (⋃ V ∈ I, sigmaDelta V).ncard + 1
        ≤ Nat.card G := by omega
    have hQ := (Nat.cast_le (α := ℚ)).2 hnat
    push_cast at hQ
    linarith

end

end CFSG.FeitThompson.Proofs
