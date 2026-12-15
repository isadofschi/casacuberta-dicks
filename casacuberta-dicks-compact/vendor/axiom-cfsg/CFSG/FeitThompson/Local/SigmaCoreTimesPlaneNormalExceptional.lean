/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaCoreTimesPlaneNormalExceptional.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallExistence
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.ExceptionalPlaneFixedFreeLines
import CFSG.FeitThompson.Local.ExceptionalSylowAbelian
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
import CFSG.FeitThompson.Local.InvariantSylowOutsideSigmaCentralizedByPlane
import CFSG.FeitThompson.Local.KappaResidualContainingComplementFitting
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
import CFSG.FeitThompson.Local.LowRankCharacteristicPrimeCutoffHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OutsideSigmaPlanePrimesTauOneOrTwo
import CFSG.FeitThompson.Local.OvergroupJoinsInvariantPrimeSubgroups
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.RegularTauAlphaFixedPoints
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerCommonFactor
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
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
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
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
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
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
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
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
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson
open _root_.Subgroup

universe u

variable {G : Type*} [Group G]

theorem eq_of_le_of_forall_prime_pow_dvd [Finite G] {C D : Subgroup G} (hCD : C ≤ D)
    (h : ∀ q : ℕ, q.Prime → q ∣ Nat.card ↥D → q ^ (Nat.card ↥D).factorization q ∣ Nat.card ↥C) :
    C = D := by
  have hfac : (Nat.card ↥D).factorization ≤ (Nat.card ↥C).factorization := by
    refine Finsupp.le_def.2 fun q => ?_
    rcases Nat.eq_zero_or_pos ((Nat.card ↥D).factorization q) with h0 | hpos
    · rw [h0]; exact Nat.zero_le _
    have hq : q ∈ (Nat.card ↥D).primeFactors := by
      rw [← Nat.support_factorization]
      exact Finsupp.mem_support_iff.2 (by omega)
    have hqp : q.Prime := Nat.prime_of_mem_primeFactors hq
    exact (hqp.pow_dvd_iff_le_factorization Nat.card_pos.ne').1
      (h q hqp (Nat.dvd_of_mem_primeFactors hq))
  exact Subgroup.eq_of_le_of_card_ge hCD
    (Nat.le_of_dvd Nat.card_pos ((Nat.factorization_le_iff_dvd Nat.card_pos.ne'
      Nat.card_pos.ne').1 hfac))

theorem commutator_eq_bot_of_forall_invariant_sylow [Finite G] {K A : Subgroup G} [K.Normal]
    (hsolv : Group.IsSolvable ↥(K ⊔ A)) (hcop : (Nat.card ↥K).Coprime (Nat.card ↥A))
    (hcent : ∀ q : ℕ, q.Prime → q ∣ Nat.card ↥K → ∀ Q : Subgroup G, Q ≤ K →
      Nat.card ↥Q = q ^ (Nat.card ↥K).factorization q → A ≤ normalizer (Q : Set G) →
      ⁅Q, A⁆ = ⊥) :
    ⁅K, A⁆ = ⊥ := by
  have hAK : A ≤ normalizer (K : Set G) := Subgroup.le_normalizer_of_normal
  have hbotnorm : A ≤ normalizer ((⊥ : Subgroup G) : Set G) := by
    intro x _
    rw [mem_normalizer_iff]
    intro y
    simp [Subgroup.mem_bot]
  have hKC : K ⊓ centralizer (A : Set G) = K := by
    refine eq_of_le_of_forall_prime_pow_dvd inf_le_left fun q hq hqK => ?_
    obtain ⟨Q, hQK, hQHall, -, hAQ⟩ :=
      exists_isHallSubgroup_subgroupOf_ge_le_normalizer_of_le_normalizer hsolv hAK hcop
        ({q} : Set ℕ) (bot_le : (⊥ : Subgroup G) ≤ K)
        (by rw [Subgroup.card_bot]; exact isPiNumber_one) hbotnorm
    have hQcard : Nat.card ↥Q = q ^ (Nat.card ↥K).factorization q :=
      natCard_eq_pow_factorization_of_isHallSubgroup_singleton hq hQK hQHall
    exact hQcard ▸ Subgroup.card_dvd_of_le
      (le_inf hQK (Subgroup.commutator_eq_bot_iff_le_centralizer.1
        (hcent q hq hqK Q hQK hQcard hAQ)))
  exact Subgroup.commutator_eq_bot_iff_le_centralizer.2 (hKC ▸ inf_le_right)

theorem commutator_subgroupOf_eq_bot_of_map {E : Subgroup G} {Q : Subgroup ↥E} {A : Subgroup G}
    (h : ⁅Q.map E.subtype, A⁆ = ⊥) : ⁅Q, A.subgroupOf E⁆ = ⊥ := by
  have hQ : Q.map E.subtype ≤ centralizer (A : Set G) :=
    Subgroup.commutator_eq_bot_iff_le_centralizer.1 h
  refine Subgroup.commutator_eq_bot_iff_le_centralizer.2 fun x hx => ?_
  rw [mem_centralizer_iff]
  intro y hy
  exact Subtype.ext ((mem_centralizer_iff.1 (hQ (Subgroup.mem_map_of_mem _ hx))) (y : G)
    (Subgroup.mem_subgroupOf.1 hy))

theorem normal_subgroupOf_sigmaCore_sup [Finite G] {M A E : Subgroup G}
    (hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E) (hEM : E ≤ M)
    (hEA : E ≤ normalizer (A : Set G)) : ((sigmaCore M ⊔ A).subgroupOf M).Normal := by
  refine Subgroup.normal_subgroupOf_of_le_normalizer ?_
  have hS : sigmaCore M ≤ normalizer ((sigmaCore M ⊔ A : Subgroup G) : Set G) :=
    le_sup_left.trans Subgroup.le_normalizer
  have hE : E ≤ normalizer ((sigmaCore M ⊔ A : Subgroup G) : Set G) :=
    le_normalizer_sup (hEM.trans (le_normalizer_sigmaCore M)) hEA
  have h := sup_le hS hE
  rwa [hsd.sup_eq] at h

theorem FTS_exceptional_normal_plane_product
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₃ : Statements.FPL_low_rank_sylow_central_product.{u})
    (h₄ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_exceptional_normal_plane_product.{u} := by
  intro G _ _ hG p M A₀ A P hc
  have hsimple := hG.isSimpleGroup
  have : Fintype G := Fintype.ofFinite G
  have hp : p.Prime := hc.prime
  have hfp := Fact.mk hp
  have hM : IsCoatom M := hc.isCoatom
  have hAP : A ≤ P := hc.le_of_A
  have hPM : P ≤ M := hc.le_of_P
  have hAM : A ≤ M := hAP.trans hPM
  have hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p := hc.isSylowSubgroupOf.2
  have hAcard : Nat.card ↥A = p ^ 2 := hc.isElementaryAbelianPlane.natCard hp.ne_zero
  have hMin : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hsolvM : Group.IsSolvable ↥M := hG.isSolvable M hM.1
  obtain ⟨hHallM, -, -⟩ := h₁ G hMin M hM
  obtain ⟨E, hEM, hsd, hPE⟩ :=
    exists_isInternalSemidirectProduct_sigmaCore_ge_of_isHallPiSubgroupOf hHallM hsolvM hPM
      (fun r hr hrP => by
        have hrp : r = p := by
          rw [hPcard] at hrP
          exact (Nat.prime_dvd_prime_iff_eq hr hp).1 (hr.dvd_of_dvd_pow hrP)
        exact hrp ▸ hc.notMem_sigmaPrimes)
  have hAE : A ≤ E := hAP.trans hPE
  have hEne : E ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hEM))
  have hsolvE : Group.IsSolvable ↥E := hG.isSolvable E hEne
  have hoddE : Odd (Nat.card ↥E) := hG.odd_natCard.of_dvd_nat (Subgroup.card_subgroup_dvd_card E)
  have hHallE : IsHallSubgroup ((sigmaPrimes M)ᶜ) (E.subgroupOf M) :=
    isHallSubgroup_subgroupOf_of_isInternalSemidirectProduct
      (isHallSubgroup_iff_isHallPiSubgroup.2 hHallM.2) hsd
  have hfacME : ∀ r : ℕ, r.Prime → r ∉ sigmaPrimes M →
      (Nat.card ↥M).factorization r = (Nat.card ↥E).factorization r := by
    intro r hr hrσ
    rw [factorization_natCard_eq_of_isHallSubgroup hHallE hr hrσ,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hEM).toEquiv]
  have hEσ : ∀ r : ℕ, r.Prime → r ∣ Nat.card ↥E → r ∉ sigmaPrimes M := fun r hr hrE =>
    notMem_sigmaPrimes_of_dvd_natCard_complement hHallM.2 hsd hr hrE
  have hrankE : ∀ q : ℕ, q.Prime → elementaryAbelianPRank q ↥(fittingRaw ↥E) ≤ 2 := by
    intro q hq
    refine le_trans (elementaryAbelianPRank_subgroup_le hq.one_lt _) ?_
    by_contra hlt
    have h3 : 3 ≤ elementaryAbelianPRank q ↥E := by omega
    obtain ⟨H, ⟨e⟩⟩ := mem_elementaryAbelianRanks.1 ((le_elementaryAbelianPRank_iff hq.one_lt).1 h3)
    have : NeZero q := ⟨hq.ne_zero⟩
    have hHcard : Nat.card ↥H = q ^ 3 := by rw [Nat.card_congr e.toEquiv]; simp
    have hqE : q ∣ Nat.card ↥E :=
      dvd_trans (by rw [hHcard]; exact dvd_pow_self q (by norm_num))
        (Subgroup.card_subgroup_dvd_card H)
    have h2 : elementaryAbelianPRank q ↥M ≤ 2 :=
      elementaryAbelianPRank_le_two_of_notMem_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
        hG.isSolvable hM hq (hEσ q hq hqE)
    have h4 := elementaryAbelianPRank_le_of_le (X := G) hq.one_lt hEM
    omega
  have hPab : IsMulCommutative ↥P := (FTS_exceptional_sylow_abelian h₁ h₃ h₄ G hG p M A₀ A P hc).1
  obtain ⟨hAset, -, -⟩ := FTS_exceptional_plane_fixed_free_lines h₁ h₃ h₄ G hG p M A₀ A P hc
  obtain ⟨hKchar, hKHall, -, -, hKP⟩ :=
    piCore_primesGT_primesGE_isCharacteristicHall_and_sup_sylow (E := ↥E) hp hoddE hrankE
  have hPEcard : Nat.card ↥(P.subgroupOf E) = p ^ (Nat.card ↥E).factorization p := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPE).toEquiv, hPcard,
      hfacME p hp hc.notMem_sigmaPrimes]
  set S : Sylow p ↥E := Sylow.ofCard (P.subgroupOf E) hPEcard with hSdef
  have hScoe : (S : Subgroup ↥E) = P.subgroupOf E := Sylow.coe_ofCard _ _
  have hSab : IsMulCommutative ↥(S : Subgroup ↥E) := by
    rw [hScoe]
    exact isMulCommutative_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hPE)
  set K : Subgroup ↥E := piCore (primesGT p) ↥E with hKdef
  have hKnormal : K.Normal := Subgroup.normal_of_characteristic K
  have hKgt : ∀ q : ℕ, q.Prime → q ∣ Nat.card ↥K → p < q := fun q hq hqK =>
    (mem_primesGT.1 (isPiNumber_iff.1 hKHall.natCard q
      (Nat.mem_primeFactors.2 ⟨hq, hqK, Nat.card_pos.ne'⟩))).2
  have hKp : ¬ p ∣ Nat.card ↥K := fun hdvd => absurd (hKgt p hp hdvd) (lt_irrefl p)
  have hLnormal : (K ⊔ (S : Subgroup ↥E)).Normal := by
    rw [← hKP S]
    exact Subgroup.normal_of_characteristic _
  have hAeq : A.subgroupOf E = powEqOneSubgroup p (S : Subgroup ↥E) := by
    ext x
    have hxA : (x : ↥E) ∈ A.subgroupOf E ↔ (x : G) ∈ (A : Set G) := Subgroup.mem_subgroupOf
    rw [hxA, hAset, mem_powEqOneSubgroup, hScoe, Subgroup.mem_subgroupOf]
    refine ⟨fun hx => ⟨hx.1, Subtype.ext (by simpa using hx.2)⟩, fun hx => ⟨hx.1, ?_⟩⟩
    have h := congrArg (fun z : ↥E => (z : G)) hx.2
    simpa using h
  have hAcardE : Nat.card ↥(A.subgroupOf E) = p ^ 2 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAE).toEquiv, hAcard]
  have hKA : ⁅K, A.subgroupOf E⁆ = ⊥ := by
    refine commutator_eq_bot_of_forall_invariant_sylow inferInstance ?_ ?_
    · rw [hAcardE]
      exact Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd hp).2 hKp).symm
    · intro q hq hqK Q hQK hQcard hAQ
      refine commutator_subgroupOf_eq_bot_of_map ?_
      set Q' : Subgroup G := Q.map E.subtype with hQ'def
      have hQ'E : Q' ≤ E := map_subtype_le _
      have hQ'M : Q' ≤ M := hQ'E.trans hEM
      have hQ'card : Nat.card ↥Q' = Nat.card ↥Q := Subgroup.card_subtype E Q
      have hqE : q ∣ Nat.card ↥E := hqK.trans (Subgroup.card_subgroup_dvd_card K)
      have hqσ : q ∉ sigmaPrimes M := hEσ q hq hqE
      have hqp : q ≠ p := (hKgt q hq hqK).ne'
      have hfacKE : (Nat.card ↥K).factorization q = (Nat.card ↥E).factorization q :=
        (factorization_natCard_eq_of_isHallSubgroup hKHall hq
          (mem_primesGT.2 ⟨hq, hKgt q hq hqK⟩)).symm
      have hQ'sylow :
          _root_.CFSG.FeitThompson.IsSylowSubgroupOf q Q' M := by
        refine ⟨hQ'M, ?_⟩
        rw [hQ'card, hQcard, hfacKE, ← hfacME q hq hqσ]
      have hAQ' : A ≤ normalizer ((Q' : Subgroup G) : Set G) := by
        have h := le_normalizer_map_subtype (E := E) hAQ
        rwa [Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hAE] at h
      exact FTS_exceptional_plane_centralizes_outside_sylow h₁ h₂ h₃ h₄ G hG p M A₀ A P hc q hq hqp
        hqσ Q' hQ'sylow hAQ'
  have hAnormalE : (A.subgroupOf E).Normal := by
    rw [hAeq]
    exact powEqOneSubgroup_sylow_normal hp S ((Nat.Prime.coprime_iff_not_dvd hp).2 hKp).symm
      hLnormal (hAeq ▸ hKA)
  have hEA : E ≤ normalizer (A : Set G) :=
    have := hAnormalE
    Subgroup.le_normalizer_of_normal_subgroupOf hAE
  exact normal_subgroupOf_sigmaCore_sup hsd hEM hEA

end

end CFSG.FeitThompson.Proofs
