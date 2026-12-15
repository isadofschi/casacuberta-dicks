/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/ExceptionalInvariantSylowSeparation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
public import CFSG.FeitThompson.Definitions.MaximalANormalizedQSubgroups
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianSylowRankTwoLocalConstraint
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ConstrainedCentralizerCoreCoverage
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.ExceptionalPlaneMaximalElementaryAbelian
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FixedMaximalElementaryAbelianTrivialAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantMaximalPrimeSubgroupsConjugate
import CFSG.FeitThompson.Local.MaximalElementaryAbelianConstrained
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonuniqueScnControlsNormalizers
import CFSG.FeitThompson.Local.OutsideSigmaNormalizerRankTwoPlane
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SupportedPlaneSylowNormalizer
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
import CFSG.FeitThompson.OddOrder.SigmaSylowTransporterFusion
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
open _root_.Subgroup Pointwise

universe u

variable {G : Type*} [Group G] [Finite G] {p q : ℕ}

theorem factorization_natCard_eq_of_isHallPiSubgroup {π : Set ℕ} {H : Subgroup G} (hq : q.Prime)
    (hH : IsHallPiSubgroup π H) (hqπ : q ∈ π) :
    (Nat.card ↥H).factorization q = (Nat.card G).factorization q := by
  have hqi : ¬ q ∣ H.index := fun hdvd =>
    hH.notMem_of_mem_primeFactors_index q
      (Nat.mem_primeFactors.2 ⟨hq, hdvd, Subgroup.index_ne_zero_of_finite⟩) hqπ
  have hsum : (Nat.card G).factorization q
      = (Nat.card ↥H).factorization q + H.index.factorization q := by
    rw [← Subgroup.card_mul_index H,
      Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite]
    simp
  rw [hsum, Nat.factorization_eq_zero_of_not_dvd hqi, Nat.add_zero]

theorem mem_maximalNormalizedPSubgroups_of_natCard {A Q : Subgroup G} (hq : q.Prime)
    (hcard : Nat.card ↥Q = q ^ (Nat.card G).factorization q)
    (hA : A ≤ normalizer (Q : Set G)) : Q ∈ maximalNormalizedPSubgroups A q := by
  have := Fact.mk hq
  refine mem_maximalNormalizedPSubgroups_of_forall (IsPGroup.of_card hcard) hA ?_
  intro R hR _ hQR
  exact ((Sylow.ofCard Q hcard).maximal_isPGroup.eq_of_le hR
    (by rw [Sylow.coe_ofCard]; exact hQR)).symm

omit [Finite G] in
theorem map_conj_inv_map_conj (Y : Subgroup G) (g : G) :
    (Y.map (MulAut.conj g⁻¹ : G →* G)).map (MulAut.conj g : G →* G) = Y := by
  have h : ((MulAut.conj (g : G) : G →* G).comp (MulAut.conj g⁻¹ : G →* G)) = MonoidHom.id G := by
    ext x; simp [MulAut.conj, mul_assoc]
  rw [Subgroup.map_map, h, Subgroup.map_id]

omit [Finite G] in
theorem map_conj_map_conj_inv (Y : Subgroup G) (g : G) :
    (Y.map (MulAut.conj g : G →* G)).map (MulAut.conj g⁻¹ : G →* G) = Y := by
  simpa using map_conj_inv_map_conj Y g⁻¹

theorem isConstrained_of_maximal_isElementaryAbelianSubgroup
    (hodd : Odd (Nat.card G)) (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable ↥H)
    (hlen : ∀ H : Subgroup G, H ≠ ⊤ → HasPLengthLeOne p ↥H) (hp : p.Prime) {A : Subgroup G}
    (hAbot : A ≠ ⊥) (hApg : IsPGroup p ↥A)
    (hA : Maximal (IsElementaryAbelianSubgroup p) A) : IsConstrained A := by
  have hπcompl : subgroupPrimeSupportCompl A = {r : ℕ | r.Prime ∧ r ≠ p} :=
    subgroupPrimeSupportCompl_eq_of_isPGroup hp hApg hAbot
  rw [isConstrained_iff]
  intro H hH hAH Y hYH hYpi hAY
  have hcop : p.Coprime (Nat.card ↥Y) := by
    rw [Nat.Prime.coprime_iff_not_dvd hp]
    intro hdvd
    have hmem := isPiSubgroup_iff.1 hYpi p (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩)
    rw [hπcompl] at hmem
    exact hmem.2 rfl
  have hle := le_map_pComplCore_of_maximal_of_le_normalizer hodd hp hAbot hA
    (hsolv H hH.ne) (hlen H hH.ne) hAH hYH hcop hAY
  rw [hπcompl]
  rwa [pComplCore_eq_piCore] at hle

theorem FTS_exceptional_invariant_sylow_separation
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_exceptional_invariant_sylow_separation.{u} := by
  intro G _ _ hG p M A₀ A P hc q hqσ g hgM _hAMg Q₁ Q₂ hQ₁ hQ₂ hAQ₁ hAQ₂
  have := hG.isSimpleGroup
  have : Fintype G := Fintype.ofFinite G
  have hp : p.Prime := hc.prime
  have := Fact.mk hp
  have hq : q.Prime := prime_of_mem_sigmaPrimes hqσ
  have hM : IsCoatom M := hc.isCoatom
  have hMin : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hMin8 : Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable⟩
  have hqp : q ≠ p := fun h => hc.notMem_sigmaPrimes (h ▸ hqσ)
  have hAea : IsElementaryAbelian p A :=
    isElementaryAbelian_of_nonempty_mulEquiv_pi hc.isElementaryAbelianPlane
  have hAcard : Nat.card ↥A = p ^ 2 := hc.isElementaryAbelianPlane.natCard hp.ne_zero
  have hAbot : A ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hAcard
    exact hp.one_lt.ne' (by nlinarith [hAcard, hp.two_le])
  have hAM : A ≤ M := hc.le_of_A.trans hc.le_of_P
  obtain ⟨-, -, hCAM, hAmax⟩ := exceptional_maximal_plane hG.not_isMulCommutative
    hG.odd_natCard hG.isSolvable hM hp hc.notMem_sigmaPrimes hc.natCard_A₀ hc.le_of_A₀
    hc.le_of_A hc.le_of_P hc.isSylowSubgroupOf.2 hAea hAcard hc.normalizer_le
  have hAmax' : Maximal (IsElementaryAbelianSubgroup p) A := by
    rw [maximal_isElementaryAbelianSubgroup_iff, ← maximal_isElementaryAbelian_iff]
    refine ⟨hAea, fun E hE hAE => ?_⟩
    rcases lt_or_eq_of_le hAE with h | h
    · exact absurd h (hAmax E hE)
    · exact h.ge
  have hlen : ∀ H : Subgroup G, H ≠ ⊤ → HasPLengthLeOne p ↥H := fun H hH =>
    hasPLengthLeOne_of_not_dvd_index_comap hp (h₂ G hMin8 p hp H hH)
  have hcon : IsConstrained A := isConstrained_of_maximal_isElementaryAbelianSubgroup
    hG.odd_natCard hG.isSolvable hlen hp hAbot hAea.isPGroup hAmax'
  have hAbot' : ⊥ < A := bot_lt_iff_ne_bot.2 hAbot
  have hAtop : A < ⊤ := lt_of_le_of_lt hAM (lt_top_iff_ne_top.2 hM.1)
  have hqπ : q ∉ subgroupPrimeSupport A := by
    rw [subgroupPrimeSupport_eq_singleton_of_isPGroup hp hAea.isPGroup hAbot]
    exact hqp
  obtain ⟨-, hHall, -⟩ := h₁ G hMin M hM
  have hfacS : (Nat.card ↥(sigmaCore M)).factorization q = (Nat.card G).factorization q :=
    factorization_natCard_eq_of_isHallPiSubgroup hq hHall hqσ
  have hQ₁card : Nat.card ↥Q₁ = q ^ (Nat.card G).factorization q := by rw [hQ₁.2, hfacS]
  have hQ₂card : Nat.card ↥Q₂ = q ^ (Nat.card G).factorization q := by
    rw [hQ₂.2, natCard_conjBy, hfacS]
  have hQ₁mem : Q₁ ∈ maximalNormalizedPSubgroups A q :=
    mem_maximalNormalizedPSubgroups_of_natCard hq hQ₁card hAQ₁
  have hQ₂mem : Q₂ ∈ maximalNormalizedPSubgroups A q :=
    mem_maximalNormalizedPSubgroups_of_natCard hq hQ₂card hAQ₂
  have hQ₁M : Q₁ ≤ M := hQ₁.1.trans (sigmaCore_le M)
  have hQ₂notM : ¬ Q₂ ≤ M := by
    intro hQ₂M
    have hQ₂g : Q₂.map (MulAut.conj g : G →* G) ≤ M := by
      refine le_trans (Subgroup.map_mono hQ₂.1) ?_
      rw [conjBy, conj_smul_eq_map_conj, map_conj_inv_map_conj]
      exact sigmaCore_le M
    have hcard : Nat.card ↥(Q₂.map (MulAut.conj g : G →* G))
        = q ^ (Nat.card ↥M).factorization q := by
      rw [Subgroup.card_map_of_injective (MulAut.conj g).injective, hQ₂card,
        factorization_eq_of_mem_sigmaPrimes hqσ]
    exact hgM (mem_of_map_conj_inv_le hqσ hQ₂g hcard
      (by rw [map_conj_map_conj_inv]; exact hQ₂M))
  have hnoconj : ∀ k ∈ constrainedCentralizerCore A, MulAut.conj k⁻¹ • Q₁ ≠ Q₂ := by
    intro k hk heq
    refine hQ₂notM ?_
    rw [← heq, conj_smul_eq_map_conj]
    have hkM : k ∈ M := hCAM (constrainedCentralizerCore_le_centralizer A hk)
    exact le_trans (Subgroup.map_mono hQ₁M) (map_conj_eq_self (M.inv_mem hkM)).le
  refine ⟨?_, ?_⟩
  ·
    by_contra hne
    have hQ₁inf : (Q₁ ⊓ M : Subgroup G) ≠ ⊥ := by
      rw [inf_eq_left.2 hQ₁M]
      exact fun h => hne (by rw [h]; simp)
    have hQ₂inf : (Q₂ ⊓ M : Subgroup G) ≠ ⊥ := fun h =>
      hne (le_bot_iff.1 (h ▸ le_inf inf_le_right (inf_le_left.trans hQ₁M)))
    obtain ⟨k, hk, hkeq⟩ := exists_mem_constrainedCentralizerCore_conj_inv_smul_eq
      hG.isSolvable hAbot' hAtop hcon hq hqπ hQ₁mem hQ₂mem (lt_top_iff_ne_top.2 hM.1) hAM
      hQ₁inf hQ₂inf
    exact hnoconj k hk hkeq
  ·
    intro X hXA hXcard
    by_contra hcontra
    rw [not_or] at hcontra
    obtain ⟨h1, h2⟩ := hcontra
    have hXbot : X ≠ ⊥ := by
      intro h
      rw [h, Subgroup.card_bot] at hXcard
      exact hp.one_lt.ne hXcard
    have hXp : IsPGroup p ↥X := IsPGroup.of_card (by rw [hXcard, pow_one])
    have hAX : A ≤ centralizer (X : Set G) := fun a ha =>
      mem_centralizer_iff.2 fun x hx => hAea.mul_comm (hXA hx) ha
    have hCXtop : centralizer (X : Set G) < ⊤ :=
      lt_of_le_of_lt (centralizer_le_normalizer _)
        (normalizer_lt_top_of_isPGroup hG.not_isMulCommutative hp hXbot hXp)
    obtain ⟨k, hk, hkeq⟩ := exists_mem_constrainedCentralizerCore_conj_inv_smul_eq
      hG.isSolvable hAbot' hAtop hcon hq hqπ hQ₁mem hQ₂mem hCXtop hAX h1 h2
    exact hnoconj k hk hkeq

end

end CFSG.FeitThompson.Proofs
