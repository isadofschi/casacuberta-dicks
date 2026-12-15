/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaSubgroupConjugateCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.NormalContainsMinimalNormal
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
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
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PComplSubgroupNormalizedBySylow
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
import CFSG.FeitThompson.Local.SigmaNormalizerNonconjugateMaximal
import CFSG.FeitThompson.Local.SigmaOvergroupConjugacy
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerOutsideComplement
import CFSG.FeitThompson.Local.SigmaTauThreePrimesDerivedContainment
import CFSG.FeitThompson.Local.SimpleGroupNormalizerProper
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SplitKernelRemovalExponentAbelianSylow
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.ComparisonWordFixedVector
import CFSG.FeitThompson.OddOrder.ConjugateAffineIntersection
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIntersectionInSupportingKernel
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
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
public import Mathlib.Algebra.Group.Submonoid.Units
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
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.FieldTheory.Finite.Trace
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep09

universe u

variable {G : Type*} [Group G] {q : ℕ}

theorem conjSub_le_of_le_conj_smul {A P : Subgroup G} {g : G} (h : A ≤ MulAut.conj g • P) :
    conjSub g A ≤ P := by
  intro x hx
  obtain ⟨a, ha, rfl⟩ := hx
  have h2 := h ha
  simp only [Subgroup.mem_pointwise_smul_iff_inv_smul_mem] at h2
  simpa [MulAut.conj] using h2

theorem conjSub_inv_eq_conj_smul (g : G) (Y : Subgroup G) :
    conjSub g⁻¹ Y = MulAut.conj g • Y := by
  rw [show conjSub g⁻¹ Y = MulAut.conj g⁻¹⁻¹ • Y from rfl, inv_inv]

theorem natCard_conjSub (g : G) (Y : Subgroup G) : Nat.card (conjSub g Y) = Nat.card Y :=
  natCard_map_conj_inv Y g

theorem isPiSubgroup_conjSub {π : Set ℕ} {Y : Subgroup G} (g : G) (h : IsPiSubgroup π Y) :
    IsPiSubgroup π (conjSub g Y) := by
  rw [isPiSubgroup_iff] at h ⊢; rwa [natCard_conjSub]

theorem conjSub_ne_bot {Y : Subgroup G} (g : G) (h : Y ≠ ⊥) : conjSub g Y ≠ ⊥ := fun hc =>
  h (Subgroup.card_eq_one.1 (by rw [← natCard_conjSub g Y, hc]; simp))

theorem conjSub_le_normalizer_conjSub {Y A : Subgroup G} (g : G)
    (h : Y ≤ normalizer (A : Set G)) :
    conjSub g Y ≤ normalizer ((conjSub g A : Subgroup G) : Set G) :=
  map_le_normalizer_map_of_le_normalizer _ h

theorem isPGroup_conjSub {A : Subgroup G} (g : G) (h : IsPGroup q ↥A) :
    IsPGroup q ↥(conjSub g A) :=
  h.of_equiv (A.equivMapOfInjective (MulAut.conj g⁻¹ : G →* G) (MulAut.conj g⁻¹).injective)

theorem mem_of_isPGroup_of_ne_bot [Finite G] {π : Set ℕ} {A : Subgroup G} (hq : q.Prime)
    (hAbot : A ≠ ⊥) (hAq : IsPGroup q ↥A) (hA : IsPiSubgroup π A) : q ∈ π := by
  have : Fact q.Prime := ⟨hq⟩
  obtain ⟨n, hn⟩ := IsPGroup.iff_card.1 hAq
  have hn0 : n ≠ 0 := fun h0 => hAbot (Subgroup.card_eq_one.1 (by rw [hn, h0, pow_zero]))
  refine isPiSubgroup_iff.1 hA q ?_
  rw [hn, Nat.primeFactors_pow _ hn0, hq.primeFactors]
  simp

theorem ne_top_of_isPiSubgroup_sigmaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable ↥H) {M : Subgroup G} (hM : IsCoatom M)
    {Y : Subgroup G} (hY : IsPiSubgroup (sigmaPrimes M) Y) : Y ≠ ⊤ := by
  intro hYtop
  have hHall : IsHallSubgroup (sigmaPrimes M) (sigmaCore M) :=
    isHallSubgroup_sigmaCore hna hodd hsolv hM
  have hne : (sigmaCore M).index ≠ 1 := fun hc =>
    hM.1 (top_le_iff.1 (Subgroup.index_eq_one.1 hc ▸ sigmaCore_le M))
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hne
  refine isPiNumber_iff.1 hHall.index p
    (Nat.mem_primeFactors.2 ⟨hp, hpd, Subgroup.index_ne_zero_of_finite⟩)
    (isPiSubgroup_iff.1 hY p (Nat.mem_primeFactors.2 ⟨hp, ?_, Nat.card_pos.ne'⟩))
  rw [hYtop, Subgroup.card_top]
  exact hpd.trans ((sigmaCore M).index_dvd_card)

theorem exists_minimal_normal_pGroup_le [Finite G] {Y : Subgroup G} (hYbot : Y ≠ ⊥)
    [Group.IsSolvable ↥Y] :
    ∃ (r : ℕ) (A : Subgroup G), r.Prime ∧ A ≤ Y ∧ A ≠ ⊥ ∧ IsPGroup r ↥A ∧
      Y ≤ normalizer (A : Set G) := by
  have : Nontrivial ↥Y := (Subgroup.nontrivial_iff_ne_bot Y).2 hYbot
  obtain ⟨A', hA'norm, hA'bot, hA'min⟩ := exists_normal_ne_bot_forall_lt_eq_bot (G := ↥Y)
  have := hA'norm
  obtain ⟨r, d, hr, hd, hcard⟩ :=
    exists_prime_card_eq_pow_of_isSolvable_of_forall_normal_lt_eq_bot hA'bot hA'min
  refine ⟨r, A'.map Y.subtype, hr, Subgroup.map_subtype_le _, ?_,
    IsPGroup.of_card (by rw [Subgroup.card_subtype, hcard]),
    le_normalizer_map_subtype_of_normal hA'norm⟩
  intro hc
  rw [← Subgroup.card_eq_one, Subgroup.card_subtype, hcard] at hc
  have : d = 0 := (Nat.pow_eq_one.1 hc).resolve_left hr.ne_one
  omega

theorem exists_conjSub_le_sigmaCore_of_isPGroup [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable ↥H) {M A : Subgroup G} (hM : IsCoatom M)
    (hq : q.Prime) (hqM : q ∈ sigmaPrimes M) (hAq : IsPGroup q ↥A) :
    ∃ g : G, conjSub g A ≤ sigmaCore M := by
  have : Fact q.Prime := ⟨hq⟩
  obtain ⟨P, hPS, hPcard⟩ := exists_subgroup_le_natCard_eq_pow_factorization hq (sigmaCore M)
  have hfac : (Nat.card ↥(sigmaCore M)).factorization q = (Nat.card G).factorization q :=
    (isHallSubgroup_sigmaCore hna hodd hsolv hM).factorization_natCard_eq hqM
  rw [hfac] at hPcard
  obtain ⟨g, hg⟩ := exists_le_conj_smul_of_isPGroup hPcard hAq
  exact ⟨g, (conjSub_le_of_le_conj_smul hg).trans hPS⟩

theorem exists_conjSub_le_of_isHallSubgroup_compl [Finite G] {T J Y : Subgroup G}
    [Group.IsSolvable ↥T]
    (hJ : IsHallSubgroup ((sigmaPrimes T)ᶜ) (J.subgroupOf T)) (hYT : Y ≤ T)
    (hY : IsPiSubgroup ((sigmaPrimes T)ᶜ) Y) : ∃ t : G, conjSub t Y ≤ J := by
  obtain ⟨E, hE, hYE⟩ :=
    exists_isHallSubgroup_ge_of_isPiSubgroup (isPiSubgroup_subgroupOf hYT hY)
  obtain ⟨t, ht⟩ := exists_conj_smul_eq_of_isHallSubgroup hE hJ
  refine ⟨(t : G)⁻¹, ?_⟩
  rw [conjSub_inv_eq_conj_smul]
  refine le_of_subgroupOf_le (Subgroup.conj_smul_le_of_le hYT t) ?_
  rw [← Subgroup.conj_smul_subgroupOf hYT t, ← ht]
  exact Subgroup.pointwise_smul_le_pointwise_smul_iff.2 hYE

theorem FTS_sigma_subgroup_conjugate_core
    (h₁ : Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₂ : Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₃ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₄ : Statements.FTS_sigma_prime_separation.{u}) :
    Statements.FTS_sigma_subgroup_conjugate_core.{u} := by
  intro G _ _ hG M hM Y hYbot hYπ
  have := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hodd := hG.odd_natCard
  have hsolv := hG.isSolvable_of_ne_top
  have _hfin : Fintype G := Fintype.ofFinite G
  have hG02 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hodd, hG.isSimpleGroup, hna, hsolv⟩
  have hHallM : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M) :=
    (isHallSubgroup_subgroupOf_sigmaCore hna hodd hsolv hM).isHallPiSubgroup
  have key : ∀ Z : Subgroup G, Z ≤ M → IsPiSubgroup (sigmaPrimes M) Z → Z ≤ sigmaCore M :=
    fun Z hZM hZ => le_sigmaCore_of_isPiSubgroup_of_isHallPiSubgroup hHallM hZM hZ
  have hYtop : Y ≠ ⊤ := ne_top_of_isPiSubgroup_sigmaPrimes hna hodd hsolv hM hYπ
  have : Group.IsSolvable ↥Y := hsolv Y hYtop
  obtain ⟨q, A, hq, hAY, hAbot, hAq, hYA⟩ := exists_minimal_normal_pGroup_le hYbot
  have hqM : q ∈ sigmaPrimes M := mem_of_isPGroup_of_ne_bot hq hAbot hAq (hYπ.of_le hAY)
  obtain ⟨h, hA⟩ := exists_conjSub_le_sigmaCore_of_isPGroup hna hodd hsolv hM hq hqM hAq
  set Y' := conjSub h Y with hY'
  set A' := conjSub h A with hA'
  have hA'bot : A' ≠ ⊥ := conjSub_ne_bot h hAbot
  have hA'q : IsPGroup q ↥A' := isPGroup_conjSub h hAq
  have hY'A' : Y' ≤ normalizer ((A' : Subgroup G) : Set G) := conjSub_le_normalizer_conjSub h hYA
  have hY'π : IsPiSubgroup (sigmaPrimes M) Y' := isPiSubgroup_conjSub h hYπ
  have hA'M : A' ≤ M := hA.trans (sigmaCore_le M)
  by_cases hcase : normalizer ((A' : Subgroup G) : Set G) ≤ M
  ·
    exact ⟨h, key Y' (hY'A'.trans hcase) hY'π⟩
  ·
    have hA'lt : A' < ⊤ := lt_of_le_of_ne le_top fun hc => hM.1 (top_le_iff.1 (hc ▸ hA'M))
    have hNlt : normalizer ((A' : Subgroup G) : Set G) < ⊤ :=
      normalizer_lt_top_of_isSimpleGroup (bot_lt_iff_ne_bot.2 hA'bot) hA'lt
    obtain ⟨T, hT, hNT⟩ := exists_isCoatom_ge_of_ne_top hNlt.ne
    have hMT : M ≠ T := fun hc => hcase (hc ▸ hNT)
    have hnc : ∀ g : G, T ≠ conjSub g M := by
      intro g hg
      refine not_exists_conj_smul_eq_of_normalizer_le hna hodd hsolv hM hT hMT hqM
        (bot_lt_iff_ne_bot.2 hA'bot) hA'M hA'q hNT ⟨g⁻¹, ?_⟩
      rw [hg]; rfl
    have hsep : sigmaPrimes M ∩ sigmaPrimes T = ∅ := h₄ G hG M T hM hT hnc
    have hqT : q ∉ sigmaPrimes T := fun hc => by
      have hmem : q ∈ sigmaPrimes M ∩ sigmaPrimes T := ⟨hqM, hc⟩
      rw [hsep] at hmem; exact hmem
    obtain ⟨-, -, hsd⟩ :=
      FBG_sigma_prime_normalizer_outside_complement h₁ h₂ h₃ G hG02 M T hM hT
        hMT q hq hqM A' hA'M hA'bot hA'q hNT hqT
    have : Group.IsSolvable ↥T := hsolv T hT.1
    have hJ : IsHallSubgroup ((sigmaPrimes T)ᶜ) ((M ⊓ T).subgroupOf T) :=
      isHallSubgroup_subgroupOf_of_isInternalSemidirectProduct
        (isHallSubgroup_subgroupOf_sigmaCore hna hodd hsolv hT) hsd
    have hY'T : Y' ≤ T := hY'A'.trans hNT
    have hY'compl : IsPiSubgroup ((sigmaPrimes T)ᶜ) Y' :=
      hY'π.mono fun p hp hpT => by
        have hmem : p ∈ sigmaPrimes M ∩ sigmaPrimes T := ⟨hp, hpT⟩
        rw [hsep] at hmem; exact hmem
    obtain ⟨t, htle⟩ := exists_conjSub_le_of_isHallSubgroup_compl hJ hY'T hY'compl
    refine ⟨h * t, ?_⟩
    rw [← conjSub_conjSub t h Y]
    exact key _ (htle.trans inf_le_left) (isPiSubgroup_conjSub t hY'π)

end

end CFSG.FeitThompson.Proofs
