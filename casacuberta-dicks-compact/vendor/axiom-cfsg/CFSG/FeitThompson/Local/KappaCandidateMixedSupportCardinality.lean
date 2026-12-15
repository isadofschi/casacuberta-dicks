/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaCandidateMixedSupportCardinality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Set.image_congr'` takes the carrier equality (`rfl`) first.
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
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
import CFSG.FeitThompson.Local.DisjointDSetsNonconjugateMaximals
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaCandidateMixedSetTi
import CFSG.FeitThompson.Local.KappaPairMixedDensity
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedElementsKappaCandidateTorus
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedKappaElementsAvoidPackets
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PacketConjugationDescription
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SignalizerPacketCardinality
import CFSG.FeitThompson.Local.TwoCoreMixedSaturationMeasure
import CFSG.FeitThompson.OddOrder.CommutingSubgroupsJoinProduct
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

theorem conjSub03_eq_conjSubgroup (Y : Subgroup G) (g : G) :
    Prep03.conjSub Y g = Prep08.conjSubgroup Y g := by
  rw [Prep03.conjSub, Prep08.conjSubgroup, conj_smul_eq_map_conj]

theorem sigR_eq_sigmaCoreSignalizer [Finite G] (a : G) :
    Prep03.sigR a = Prep08.sigmaCoreSignalizer G a := (rfl)

theorem sigmaDelta_eq_sigmaPacketSupport [Finite G] (T : Subgroup G) :
    Prep03.sigmaDelta T = Prep08.sigmaPacketSupport G T := by
  ext y
  simp only [Prep03.sigmaDelta, Prep03.sat, Prep03.conjSet, Prep08.sigmaPacketSupport,
    Prep08.sigmaPacket, Prep08.conjSet, sigR_eq_sigmaCoreSignalizer, Set.mem_iUnion,
    Set.mem_image, Set.singleton_mul, Set.mem_smul_set, smul_eq_mul, exists_prop]
  tauto

theorem natCard_of_isDirect [Finite G] {X Y W : Subgroup G} (h : Prep03.IsDirect X Y W) :
    Nat.card X = Nat.card Y * Nat.card W := by
  obtain ⟨-, -, hsup, hinf, hcomm⟩ := h
  have hc : ∀ x ∈ Y, ∀ y ∈ W, Commute x y := by
    intro x hx y hy
    exact ((mem_centralizer_iff.1
      ((Subgroup.commutator_eq_bot_iff_le_centralizer.1 hcomm) hx)) y hy).symm
  exact natCard_of_coe_eq_mul (by rw [← hsup]; exact coe_sup_eq_mul_of_commute hc) hinf

theorem isTIWithNormalizer_mixedTorusSet [Finite G] {Z : Subgroup G} {I : Set (Subgroup G)}
    {KT : Subgroup G → Subgroup G} (hne : (Prep03.mixedTorusSet Z I KT).Nonempty)
    (hnorm : normalizer (Prep03.mixedTorusSet Z I KT) = Z)
    (hti : ∀ g : G, g ∉ Z →
      Prep03.mixedTorusSet Z I KT ∩ Prep03.conjSet (Prep03.mixedTorusSet Z I KT) g = ∅) :
    IsTIWithNormalizer (Prep03.mixedTorusSet Z I KT) Z where
  nonempty := hne
  one_notMem := fun h => h.1.2 rfl
  normalizer_eq := hnorm
  disjoint_conj_image := by
    intro g hg
    have hg' : g⁻¹ ∉ Z := fun hc => hg (by simpa using inv_mem hc)
    rw [Set.disjoint_iff_inter_eq_empty]
    refine Eq.trans (congrArg _ ?_) (hti g⁻¹ hg')
    exact (Set.image_congr' rfl fun x => by simp only [MulAut.conj_apply, inv_inv]).symm

theorem finsum_natCast_int_rat {α : Type*} {I : Set α} (hI : I.Finite) (f : α → ℕ) :
    ((∑ᶠ V ∈ I, (f V : ℤ) : ℤ) : ℚ) = ∑ᶠ V ∈ I, (f V : ℚ) := by
  classical
  rw [finsum_mem_eq_finite_toFinset_sum _ hI, finsum_mem_eq_finite_toFinset_sum _ hI]
  push_cast
  rfl

theorem measure_formula [Finite G] {I : Set (Subgroup G)} {KT AT : Subgroup G → Subgroup G}
    {Z : Subgroup G} {n : ℕ}
    (hfac : ∀ V ∈ I, Nat.card Z = Nat.card (KT V) * Nat.card (AT V))
    (hcount : (n : ℤ)
      = (Nat.card Z : ℤ) + (I.ncard : ℤ) - 1 - ∑ᶠ V ∈ I, (Nat.card (AT V) : ℤ)) :
    (Z.index : ℚ) * (n : ℚ)
      = (Nat.card G : ℚ) * (1 + ((I.ncard : ℚ) - 1) / (Nat.card Z : ℚ)
          - ∑ᶠ V ∈ I, (1 : ℚ) / (Nat.card (KT V) : ℚ)) := by
  classical
  have hI : I.Finite := Set.toFinite I
  have hz0 : ((Nat.card Z : ℚ)) ≠ 0 := by
    have : (0 : ℚ) < (Nat.card Z : ℚ) := by exact_mod_cast Nat.card_pos (α := Z)
    exact this.ne'
  have hsum : ∑ᶠ V ∈ I, (1 : ℚ) / (Nat.card (KT V) : ℚ)
      = (∑ᶠ V ∈ I, (Nat.card (AT V) : ℚ)) / (Nat.card Z : ℚ) := by
    rw [finsum_mem_eq_finite_toFinset_sum _ hI, finsum_mem_eq_finite_toFinset_sum _ hI,
      Finset.sum_div]
    refine Finset.sum_congr rfl fun V hV => ?_
    have hV' : V ∈ I := hI.mem_toFinset.1 hV
    have hK : (0 : ℚ) < (Nat.card (KT V) : ℚ) := by exact_mod_cast Nat.card_pos (α := KT V)
    have hA : (0 : ℚ) < (Nat.card (AT V) : ℚ) := by exact_mod_cast Nat.card_pos (α := AT V)
    rw [show (Nat.card Z : ℚ) = (Nat.card (KT V) : ℚ) * (Nat.card (AT V) : ℚ) from by
      rw [← Nat.cast_mul, hfac V hV']]
    field_simp
  have hGz : (Nat.card G : ℚ) = (Z.index : ℚ) * (Nat.card Z : ℚ) := by
    rw [← Nat.cast_mul, Subgroup.index_mul_card]
  have hcountQ : (n : ℚ)
      = (Nat.card Z : ℚ) + (I.ncard : ℚ) - 1 - ∑ᶠ V ∈ I, (Nat.card (AT V) : ℚ) := by
    have := congrArg (fun m : ℤ => (m : ℚ)) hcount
    simpa [finsum_natCast_int_rat hI (fun V => Nat.card (AT V))] using this
  rw [hsum, hGz, hcountQ]
  field_simp
  ring

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep03

universe u

theorem FNI_kappa_candidate_mixed_support_cardinality
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_candidate_family_common_factors.{u})
    (h₃ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FTS_canonical_signalizer_structure.{u})
    (h₆ : Statements.FTS_sigma_prime_separation.{u})
    (h₇ : Statements.FTS_signalizer_unique_supporting_maximum.{u})
    (h₈ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_candidate_mixed_support_cardinality.{u} := by
  intro G _ _ M K A Z I KT hs
  have hamb : Prep03.IsAmbient G := hs.base.ambient
  have hmin08 : Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.odd_natCard, hamb.forall_isSolvable⟩
  obtain ⟨-, -, hmain, -⟩ := h₂ G M K A Z I hs.base hs.I_eq
  obtain ⟨hknonempty, hb, hcpair⟩ := hmain KT hs.KT_self hs.KT_hall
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
  obtain ⟨hdesc, hne, hT0card⟩ := FNI_kappa_candidate_mixed_set_description h₂ G M K A Z I KT hs
  obtain ⟨hnorm, hti⟩ := FNI_kappa_candidate_mixed_set_ti h₁ h₂ h₃ h₄ h₈ G M K A Z I KT hs
  have havoid := FNI_kappa_mixed_elements_avoid_packets h₁ h₄ h₅ h₆ h₇ h₈ G hamb
  have hTI : IsTIWithNormalizer (mixedTorusSet Z I KT) Z :=
    isTIWithNormalizer_mixedTorusSet hne hnorm hti
  have hsatcard : (Prep03.sat (mixedTorusSet Z I KT)).ncard
      = Z.index * (mixedTorusSet Z I KT).ncard := by
    rw [sat_eq_conjugatesOfSet]
    exact ncard_conjugatesOfSet_eq_index_mul_ncard hTI
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    rw [hsatcard]
    push_cast
    exact measure_formula (fun V hV => natCard_of_isDirect (hb V hV).2.1) hT0card
  ·
    obtain ⟨t, ht⟩ := hne
    exact ⟨t, by rw [sat_eq_conjugatesOfSet]; exact Group.subset_conjugatesOfSet ht⟩
  ·
    intro V hV
    rw [sigmaDelta_eq_sigmaPacketSupport]
    exact (FTS_packet_cardinality h₁ h₅ h₆ G hmin08 V (hcoatom V hV)).2
  ·
    intro V hV
    rw [Set.disjoint_left]
    intro x hx hxD
    rw [sat_eq_conjugatesOfSet, Group.mem_conjugatesOfSet_iff] at hx
    obtain ⟨t, ht, hconj⟩ := hx
    obtain ⟨c, hc⟩ := isConj_iff.1 hconj
    have hinv :=
      (FTS_packet_conjugation_description h₅ h₆ G hmin08 V (hcoatom V hV) _ rfl).2.2.2.1
    rw [sigmaDelta_eq_sigmaPacketSupport] at hxD
    have htD : t ∈ Prep08.sigmaPacketSupport G V := by
      have hmem : t ∈ Prep08.conjSet (Prep08.sigmaPacketSupport G V) c :=
        ⟨x, hxD, by rw [← hc]; group⟩
      rwa [hinv c] at hmem
    rw [hdesc] at ht
    obtain ⟨W, hW, a, ha, ha1, b, hbK, hb1, htab⟩ := Set.mem_iUnion₂.1 ht
    refine havoid W (KT W) (hcoatom W hW) (hknonempty W hW) (hhall W hW) a ha ha1 b hbK hb1 V
      (hcoatom V hV) ?_
    rw [sigmaDelta_eq_sigmaPacketSupport, ← htab]
    exact htD
  ·
    intro V hV V' hV' hVV'
    have hnc : ∀ g : G, V' ≠ Prep08.conjSubgroup V g := fun g hg =>
      (hcpair V hV V' hV' hVV').2.2 ⟨g, by rw [conjSub03_eq_conjSubgroup, ← hg]⟩
    have hd := FTS_nonconjugate_packets_disjoint h₅ h₆ G hmin08 V V' (hcoatom V hV)
      (hcoatom V' hV') hnc
    rw [sigmaDelta_eq_sigmaPacketSupport, sigmaDelta_eq_sigmaPacketSupport,
      Set.disjoint_iff_inter_eq_empty]
    exact hd
  ·
    rw [sat_eq_conjugatesOfSet]
    intro h
    obtain ⟨t, ht, hc⟩ := Group.mem_conjugatesOfSet_iff.1 h
    exact hTI.one_notMem (by rwa [isConj_one_left.1 hc] at ht)
  ·
    intro V hV
    rw [sigmaDelta_eq_sigmaPacketSupport]
    exact (FTS_packet_conjugation_description h₅ h₆ G hmin08 V (hcoatom V hV) _ rfl).2.2.2.2

end

end CFSG.FeitThompson.Proofs
