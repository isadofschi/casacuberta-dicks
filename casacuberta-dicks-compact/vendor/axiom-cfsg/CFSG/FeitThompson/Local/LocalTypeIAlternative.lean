/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/LocalTypeIAlternative.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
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
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NonTIFittingNilpotentCoreBetaExclusion
public import CFSG.FeitThompson.Local.Omega1CentralizerCommutatorBound
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
import CFSG.FeitThompson.OddOrder.FreeActionKernelCongruence
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.TINormalCentralSectionGeometry
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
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
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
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
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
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
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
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
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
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
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise _root_.CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] [Finite G] {M K U : Subgroup G}

namespace LocalTypeIAlternative

omit [Finite G] in
theorem le_normalizer_hallCoreIn (M : Subgroup G) :
    M ≤ normalizer ((hallCoreIn M : Subgroup G) : Set G) := by
  rw [hallCoreIn_eq]
  exact le_normalizer_map_subtype_of_characteristic _ M.le_normalizer

theorem exists_isSylowProduct (X : Subgroup G) (π : Set ℕ) :
    ∃ Y : Subgroup G, IsSylowProduct Y X π := by
  classical
  refine ⟨_, fun p => if hp : p.Prime then
      have := Fact.mk hp
      ((Classical.arbitrary (Sylow p ↥X) : Subgroup ↥X)).map X.subtype
    else ⊥, fun p _ _ => ?_, rfl⟩
  by_cases hp : p.Prime
  · have := Fact.mk hp
    refine ⟨?_, ?_⟩
    · simp only [dite_eq_left hp]
      exact Subgroup.map_subtype_le _
    · simp only [dite_eq_left hp]
      rw [Subgroup.card_map_of_injective X.subtype_injective]
      exact (Classical.arbitrary (Sylow p ↥X)).card_eq_multiplicity
  · refine ⟨?_, ?_⟩
    · simp only [dite_eq_right hp]
      exact bot_le
    · simp only [dite_eq_right hp, Nat.factorization_eq_zero_of_not_prime _ hp, pow_zero,
        Subgroup.card_bot]

end LocalTypeIAlternative

open LocalTypeIAlternative

theorem hallCoreIn_le_mixedFitting (M : Subgroup G) : hallCoreIn M ≤ mixedFitting M := by
  rw [hallCoreIn_eq, mixedFitting_eq]
  exact Subgroup.map_mono hallCore_le_fittingRaw

theorem normalizer_sharp_hallCoreIn_eq (hG : IsFBGAmbient G) (hM : IsCoatom M)
    (hne : hallCoreIn M ≠ ⊥) : normalizer (sharp (hallCoreIn M)) = M := by
  have := hG.isSimpleGroup
  rw [sharp_eq, normalizer_sdiff_singleton_one]
  exact normalizer_eq_of_isCoatom hM hne (hallCoreIn_le M) (le_normalizer_hallCoreIn M)

theorem natCard_dvd_sub_one_of_forall_inf_centralizer_eq_bot {H Z W : Subgroup G} (hZH : Z ≤ H)
    (hWZ : W ≤ normalizer (Z : Set G))
    (hfree : ∀ w ∈ W, w ≠ 1 → H ⊓ centralizer {w} = ⊥) :
    Nat.card ↥W ∣ Nat.card ↥Z - 1 := by
  let _ : MulDistribMulAction ↥W ↥Z := MulDistribMulAction.compHom ↥Z (Subgroup.inclusion hWZ)
  refine card_dvd_card_sub_one_of_smul_eq_self ↥W ↥Z ?_
  intro z hz w hw
  by_contra hw1
  have hcoe : ((w : G)) * (z : G) * ((w : G))⁻¹ = (z : G) := congrArg Subtype.val hw
  have hw1' : (w : G) ≠ 1 := fun h => hw1 (Subtype.ext h)
  have hmem : (z : G) ∈ H ⊓ centralizer {(w : G)} :=
    Subgroup.mem_inf.2 ⟨hZH z.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 (by
      calc (z : G) * (w : G) = ((w : G) * (z : G) * ((w : G))⁻¹) * (w : G) := by rw [hcoe]
        _ = (w : G) * (z : G) := by group)⟩
  rw [hfree (w : G) w.2 hw1', Subgroup.mem_bot] at hmem
  exact hz (Subtype.ext hmem)

theorem ne_bot_of_isLocalKappaSetup_of_eq_bot
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_local_nilpotent_hall_core.{u})
    (hG : IsFBGAmbient G) (hsetup : IsLocalKappaSetup M K U) (hK : K = ⊥) : U ≠ ⊥ := by
  intro hU
  obtain ⟨⟨hHbot, -, hSM, -⟩, -⟩ := h₃ G hG M K U hsetup
  have hMS : M = sigmaCore M := by
    have h := hsetup.semidirect_M.sup_eq
    rw [hK, hU] at h
    simpa using h.symm
  have : Group.IsSolvable ↥M := hG.isSolvable M hsetup.isCoatom.1
  have hMbot : M = ⊥ := eq_bot_of_isSolvable_of_le_commutator_self M (hMS.le.trans hSM)
  exact absurd (le_bot_iff.1 (hMbot ▸ hallCoreIn_le M)) hHbot.ne'

theorem exists_isFittingOverlapSetup_of_not_disjoint (hM : IsCoatom M) {g : G} (hgM : g ∉ M)
    (hd : ¬ Disjoint (sharp (hallCoreIn M)) (MulAut.conj g '' sharp (hallCoreIn M))) :
    ∃ X : Subgroup G, IsFittingOverlapSetup M X g⁻¹ := by
  rw [Set.not_disjoint_iff] at hd
  obtain ⟨x, ⟨hxH, hx1⟩, y, ⟨hyH, hy1⟩, hxy⟩ := hd
  refine ⟨mixedFitting M ⊓ conjSubgroup (mixedFitting M) g⁻¹, hM, ?_, rfl, ?_⟩
  · exact fun hc => hgM (by simpa using M.inv_mem hc)
  · refine fun hbot => hx1 ?_
    have hxmem : x ∈ mixedFitting M ⊓ conjSubgroup (mixedFitting M) g⁻¹ := by
      refine ⟨hallCoreIn_le_mixedFitting M hxH, ?_⟩
      refine mem_conjSubgroup.2 ⟨y, hallCoreIn_le_mixedFitting M hyH, ?_⟩
      simpa [MulAut.conj_apply] using hxy
    rw [hbot, Subgroup.mem_bot] at hxmem
    exact hxmem

theorem exponent_dvd_sub_one_of_characteristic_of_natCard_eq
    {H Z U₀ : Subgroup G} (hZH : Z ≤ H) (hchar : (Z.subgroupOf H).Characteristic)
    (hU₀N : U₀ ≤ normalizer (H : Set G))
    (hfree : ∀ x ∈ U₀, x ≠ 1 → H ⊓ centralizer {x} = ⊥) {q : ℕ} (hZcard : Nat.card ↥Z = q) :
    Monoid.exponent ↥U₀ ∣ q - 1 := by
  have hU₀Z : U₀ ≤ normalizer (Z : Set G) := by
    have h := le_normalizer_map_subtype_of_characteristic (Z.subgroupOf H) hU₀N
    rwa [Subgroup.map_subgroupOf_eq_of_le hZH] at h
  have hdvd : Nat.card ↥U₀ ∣ Nat.card ↥Z - 1 :=
    natCard_dvd_sub_one_of_forall_inf_centralizer_eq_bot hZH hU₀Z hfree
  rw [← hZcard]
  exact Group.exponent_dvd_nat_card.trans hdvd

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson CFSG.FeitThompson.LocalTypeIAlternative
  Subgroup _root_.CFSG.FeitThompson

universe u

theorem FBG_local_type_I_alternative
    (h₁ : Statements.FBG_abelian_fitting_overlap_rank_two.{u})
    (h₂ : Statements.FBG_local_inertia_and_exponent_complement.{u})
    (h₃ : Statements.FBG_local_nilpotent_hall_core.{u})
    (h₄ : Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₅ : Statements.FBG_nonabelian_fitting_overlap_central_lines.{u})
    (h₆ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₇ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₈ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_local_type_I_alternative.{u} := by
  intro G _ _ hG M K U hsetup hK
  obtain ⟨⟨hHbot, -, -, -, -, -, -⟩, -⟩ := h₃ G hG M K U hsetup
  by_cases hTI : IsTIWithNormalizer (sharp (hallCoreIn M)) M
  · exact Or.inl hTI
  have hg : ∃ g : G, g ∉ M ∧
      ¬ Disjoint (sharp (hallCoreIn M)) (MulAut.conj g '' sharp (hallCoreIn M)) := by
    by_contra hc
    refine hTI ⟨sharp_nonempty_iff.2 hHbot.ne', one_notMem_sharp _,
      normalizer_sharp_hallCoreIn_eq hG hsetup.isCoatom hHbot.ne', fun g hgM => ?_⟩
    by_contra hdis
    exact hc ⟨g, hgM, hdis⟩
  obtain ⟨g, hgM, hd⟩ := hg
  obtain ⟨X, hX⟩ := exists_isFittingOverlapSetup_of_not_disjoint hsetup.isCoatom hgM hd
  by_cases habel : IsMulCommutative ↥(hallCoreIn M)
  ·
    exact Or.inr (Or.inl ⟨habel, (h₁ G hG M X g⁻¹ hX habel).1⟩)
  obtain ⟨hXprime, hcyc, hZ⟩ := h₅ G hG M X g⁻¹ hX habel
  have hU : U ≠ ⊥ := ne_bot_of_isLocalKappaSetup_of_eq_bot h₃ hG hsetup hK
  obtain ⟨-, U₁, U₀, -, hU₀U, -, -, -, hexp, hfree⟩ := h₂ G hG M K U hsetup hU
  obtain ⟨Y, hY⟩ := exists_isSylowProduct (mixedFitting M) {p : ℕ | p.Prime ∧ p ∉ sigmaPrimes M}
  obtain ⟨-, hHS, hXS, -⟩ :=
    FBG_nonti_fitting_nilpotent_core_and_beta_exclusion h₄ h₆ h₇ h₈ G hG M X g⁻¹ hX Y hY
  have hXH : X ≤ hallCoreIn M := hHS ▸ hXS
  have hU₀N : U₀ ≤ normalizer ((hallCoreIn M : Subgroup G) : Set G) :=
    (hU₀U.trans hsetup.le_M_U).trans (le_normalizer_hallCoreIn M)
  refine Or.inr (Or.inr ⟨fun r hr => ?_, Nat.card ↥X, ?_, hcyc⟩)
  · obtain ⟨Z₀, hZ₀set, hZ₀char, hZ₀card⟩ := hZ r hr
    have hZ₀H : Z₀ ≤ hallCoreIn M := by
      intro z hz
      have hmem : z ∈ pTorsionSet r
          (centreIn (_root_.CFSG.FeitThompson.pCoreIn r (hallCoreIn M))) := by
        rw [← hZ₀set]; exact hz
      exact _root_.CFSG.FeitThompson.pCoreIn_le r (hallCoreIn M)
        (centreIn_le _ (pTorsionSet_subset hmem))
    rw [← hexp]
    exact exponent_dvd_sub_one_of_characteristic_of_natCard_eq hZ₀H hZ₀char hU₀N hfree hZ₀card
  · exact Nat.mem_primeFactors.2 ⟨hXprime, Subgroup.card_dvd_of_le hXH, Nat.card_pos.ne'⟩

end

end CFSG.FeitThompson.Proofs
