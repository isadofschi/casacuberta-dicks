/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OverlapKappaExceptionalPrimeCube.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeActionDetectedOnPrimeTorsion
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
import CFSG.FeitThompson.Local.ElementaryMaximalPLengthOneConstraint
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FixedLineCharacteristicChainPrimeFactors
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HighRankMaximalPlaneCommutatorPrimePower
import CFSG.FeitThompson.Local.LowRankSylowCentralProduct
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.Omega1CentralizerCommutatorBound
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankTwoAutomorphismLinearQuotient
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SecondCenterPlaneCharacteristicCentralizer
import CFSG.FeitThompson.Local.SecondCenterTorsionNoncyclic
import CFSG.FeitThompson.Local.SigmaConjugateIntersectionCyclic
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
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
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem fittingIn_eq_mixedFitting [Finite G] (M : Subgroup G) :
    CFSG.FeitThompson.fittingIn M = mixedFitting M := (mixedFitting_eq M).symm

theorem conj_mem_centreIn_of_mem_normalizer {P : Subgroup G} {k : G}
    (hk : k ∈ Subgroup.normalizer (P : Set G)) {x : G}
    (hx : x ∈ P ⊓ Subgroup.centralizer (P : Set G)) :
    k * x * k⁻¹ ∈ P ⊓ Subgroup.centralizer (P : Set G) := by
  obtain ⟨hxP, hxc⟩ := Subgroup.mem_inf.mp hx
  refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_normalizer_iff.mp hk x).mp hxP, ?_⟩
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  have hy' : k⁻¹ * y * k ∈ P := by
    have h2 : k * (k⁻¹ * y * k) * k⁻¹ = y := by group
    exact (Subgroup.mem_normalizer_iff.mp hk (k⁻¹ * y * k)).mpr (by rw [h2]; exact hy)
  have hcomm := (Subgroup.mem_centralizer_iff.mp hxc) (k⁻¹ * y * k) hy'
  calc y * (k * x * k⁻¹) = k * ((k⁻¹ * y * k) * x) * k⁻¹ := by group
    _ = k * (x * (k⁻¹ * y * k)) * k⁻¹ := by rw [hcomm]
    _ = (k * x * k⁻¹) * y := by group

theorem le_normalizer_centreIn_of_le_normalizer {P L : Subgroup G}
    (h : L ≤ Subgroup.normalizer (P : Set G)) :
    L ≤ Subgroup.normalizer ((P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) : Set G) := by
  intro k hk
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨fun hx => conj_mem_centreIn_of_mem_normalizer (h hk) hx, fun hx => ?_⟩
  have h3 := conj_mem_centreIn_of_mem_normalizer (inv_mem (h hk)) hx
  have h4 : k⁻¹ * (k * x * k⁻¹) * k⁻¹⁻¹ = x := by group
  rw [h4] at h3
  exact h3

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson Pointwise

universe u

theorem FBG_overlap_kappa_exceptional_prime_cube
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nonabelian_fitting_overlap_maximal_plane.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_overlap_kappa_fixed_line_order_position.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_overlap_kappa_exceptional_prime_cube.{u} := by
  intro G _ _ hG M hM g hg X hX hXne H hH hHnab K hKne hKhall hHS hsemi p hp P hP Z₀ hZ₀ hCZ hKnd
  obtain ⟨hpp, hKcyc, hKstarCard, hKstarLeP, -⟩ :=
    h₂ G hG M hM g hg X hX hXne H hH hHnab K hKne hKhall hHS hsemi p hp P hP Z₀ hZ₀
      (H ⊓ Subgroup.centralizer (K : Set G)) rfl
  have hfactp : Fact p.Prime := ⟨hpp⟩
  have hpodd : Odd p := by
    refine Odd.of_dvd_nat hG.odd_natCard ?_
    rw [hp]
    exact Subgroup.card_subgroup_dvd_card X
  have hPP : P = pCoreIn p H := by rw [hP]
  have hPH : P ≤ H := by rw [hPP, pCoreIn_eq]; exact Subgroup.map_subtype_le _
  have hPp : IsPGroup p ↥P := by rw [hPP]; exact isPGroup_pCoreIn hpp H
  have hKM : K ≤ M := hKhall.1
  have hKnH : K ≤ Subgroup.normalizer (H : Set G) := fun k hk => hsemi.le_normalizer (hKM hk)
  have hKnP : K ≤ Subgroup.normalizer (P : Set G) := by
    rw [hPP]; exact le_normalizer_pCoreIn (G := G) p (X := H) (L := K) hKnH
  have hKnZc : K ≤ Subgroup.normalizer
      ((P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) : Set G) :=
    le_normalizer_centreIn_of_le_normalizer hKnP
  have hZ₀sub : Z₀ ⊆ ((P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) : Set G) := by
    rw [hZ₀]; intro z hz; exact hz.1
  have hamb : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsetup : CFSG.FeitThompson.IsFittingOverlapSetup M X g := by
    refine ⟨hM, hg, ?_, hXne⟩
    rw [hX, CFSG.FeitThompson.fittingIn_eq_mixedFitting]
  have hpmem : p ∈ (Nat.card ↥X).primeFactors := by
    rw [← hp, Nat.mem_primeFactors]
    exact ⟨hpp, dvd_rfl, hpp.pos.ne'⟩
  have hPeq : pCoreIn p (CFSG.FeitThompson.hallCoreIn M) = P := by rw [hPP, hH]
  obtain ⟨hPnab0, ⟨Q, hQ⟩, ⟨Z₀', hZ₀'coe, hZ₀'char, hZ₀'card, A, hAdirect, hAea, hAcard, hAmax⟩,
      -, -⟩ :=
    h₁ G hamb M X g hsetup (by rw [← hH]; exact hHnab) p hpmem X le_rfl hp.symm
  rw [hPeq] at hPnab0 hQ hZ₀'coe
  have hPnab : ¬ IsMulCommutative ↥P := hPnab0
  have hZ₀'Z₀ : (Z₀' : Set G) = Z₀ := by
    rw [hZ₀'coe, hZ₀]
    ext z
    rw [mem_pTorsionSet, centreIn_eq]
    rfl
  have hPne : P ≠ ⊥ := by
    intro h
    rw [h] at hPnab
    exact hPnab ⟨⟨fun a b => Subtype.ext (by
      simp [Subgroup.mem_bot.mp a.2, Subgroup.mem_bot.mp b.2])⟩⟩
  have hKpi : ∀ r ∈ (Nat.card ↥K).primeFactors, r ∈ kappaPrimes M := by
    intro r hr
    have hcardeq : Nat.card ↥(K.subgroupOf M) = Nat.card ↥K :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKM).toEquiv
    exact isPiSubgroup_iff.mp hKhall.2.isPiSubgroup r (by rw [hcardeq]; exact hr)
  have hcop : (Nat.card ↥K).Coprime p := by
    rw [Nat.coprime_comm, hpp.coprime_iff_not_dvd]
    intro hdvd
    have hmem : p ∈ kappaPrimes M :=
      hKpi p (Nat.mem_primeFactors.mpr ⟨hpp, hdvd, Nat.card_pos.ne'⟩)
    exact notMem_sigmaPrimes_of_mem_kappaPrimes hmem
      (CFSG.FeitThompson.Proofs.mem_sigmaPrimes_of_isPGroup_le_sigmaCore hpp hPne hPp
        (by rw [← hHS]; exact hPH))
  have hZcAbel : ∀ a b : ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G), a * b = b * a := by
    intro a b
    have h6 := (Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp a.2).2) (b : G)
      (Subgroup.mem_inf.mp b.2).1
    exact Subtype.ext (by simpa using h6.symm)
  let _ : CommGroup ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) :=
    { (inferInstance : Group ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G)) with
      mul_comm := hZcAbel }
  have hZcP : IsPGroup p ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) :=
    hPp.to_le inf_le_left
  have hfix : ∀ (b : ↥K) (x : ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G)),
      x ^ p = 1 → (conjOnNormalized _ hKnZc) b x = x := by
    intro b x hx
    have hxp : ((x : G)) ^ p = 1 := by
      have h7 := congrArg
        (fun y : ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) => (y : G)) hx
      simpa using h7
    have hxZ₀ : (x : G) ∈ Z₀ := by rw [hZ₀]; exact ⟨x.2, hxp⟩
    have hxmem : (x : G) ∈ H ⊓ Subgroup.centralizer (K : Set G) := by
      have h8 : (x : G) ∈ ((H ⊓ Subgroup.centralizer (K : Set G) : Subgroup G) : Set G) := by
        rw [hCZ]; exact hxZ₀
      exact h8
    have hcomm := (Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hxmem).2) (b : G) b.2
    apply Subtype.ext
    rw [conjOnNormalized_apply_coe, hcomm, mul_inv_cancel_right]
  have hact_one : ∀ b : ↥K, (conjOnNormalized _ hKnZc) b = 1 :=
    eq_one_of_forall_pow_eq_one hpp hZcP hcop _ hfix
  have hZcCK : (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) ≤
      Subgroup.centralizer (K : Set G) := by
    intro z hz
    rw [Subgroup.mem_centralizer_iff]
    intro k hk
    have h3 : k * z * k⁻¹ = z := by
      have h8 := congrArg
        (fun (f : MulAut ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G)) =>
          ((f ⟨z, hz⟩ : ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G)) : G))
        (hact_one ⟨k, hk⟩)
      simpa [conjOnNormalized_apply_coe] using h8
    calc k * z = k * z * k⁻¹ * k := by group
      _ = z * k := by rw [h3]
  have hZcsub : ((P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) : Set G) ⊆ Z₀ := by
    rw [← hCZ]
    intro z hz
    exact Subgroup.mem_inf.mpr ⟨hPH (Subgroup.mem_inf.mp hz).1, hZcCK hz⟩
  have hZcZ₀ : ((P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) : Set G) = Z₀ :=
    Set.Subset.antisymm hZcsub hZ₀sub
  have hZccard : Nat.card ↥(P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) = p := by
    have heq : (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) = Z₀' :=
      SetLike.coe_injective (by rw [hZcZ₀, hZ₀'Z₀])
    rw [heq]; exact hZ₀'card
  have hfaith : ∀ k ∈ K, (∀ x ∈ P, k⁻¹ * x * k = x) → k = 1 := by
    intro k hk hcent
    by_contra hk1
    have hkappane : (kappaPrimes M).Nonempty := by
      obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥K)
        (fun h => hKne (Subgroup.card_eq_one.mp h))
      exact ⟨q, hKpi q (Nat.mem_primeFactors.mpr ⟨hq, hqd, Nat.card_pos.ne'⟩)⟩
    have hhall3 : CFSG.FeitThompson.Prep03.IsHallPiOf (kappaPrimes M) K M :=
      ⟨hKM, hKpi, fun r hr => hKhall.2.notMem_of_mem_primeFactors_index r hr⟩
    have hsemi3 : CFSG.FeitThompson.Prep03.IsSemidirect M (sigmaCore M) K := by
      refine ⟨?_, hKM, ?_, ?_, ?_⟩
      · rw [← hHS, ← hsemi.sup_eq]; exact le_sup_left
      · rw [← hHS]; exact hsemi.le_normalizer
      · rw [← hHS]; exact hsemi.sup_eq
      · rw [← hHS]; exact disjoint_iff.mp hsemi.disjoint
    have hsetup3 : CFSG.FeitThompson.Prep03.IsKappaSetup G M K
        (CFSG.FeitThompson.Prep03.cent (sigmaCore M) (K : Set G))
        (K ⊔ CFSG.FeitThompson.Prep03.cent (sigmaCore M) (K : Set G)) :=
      ⟨⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩,
        hM, hkappane, hhall3, rfl, rfl⟩
    obtain ⟨-, -, -, hcentX⟩ := h₃ G M K _ _ hsetup3 hsemi3
    have hzle : Subgroup.zpowers k ≤ K := Subgroup.zpowers_le.mpr hk
    have hzne : Subgroup.zpowers k ≠ ⊥ := fun h => hk1 (Subgroup.zpowers_eq_bot.mp h)
    have hcc := hcentX (Subgroup.zpowers k) hzle hzne
    have hPA : P ≤ CFSG.FeitThompson.Prep03.cent (sigmaCore M)
        ((Subgroup.zpowers k : Subgroup G) : Set G) := by
      intro x hx
      refine Subgroup.mem_inf.mpr ⟨by rw [← hHS]; exact hPH hx, ?_⟩
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
      have hcomm : k * x = x * k := by
        have h9 := hcent x hx
        calc k * x = k * (k⁻¹ * x * k) := by rw [h9]
          _ = x * k := by group
      exact ((show Commute k x from hcomm).zpow_left n).eq
    rw [hcc] at hPA
    have hPZc : P ≤ (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) := by
      intro x hx
      have h10 : x ∈ Z₀ := by
        rw [← hCZ, hHS]
        exact hPA hx
      exact hZ₀sub h10
    exact hPnab ⟨⟨fun a b => Subtype.ext
      (((Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp (hPZc a.2)).2) (b : G) b.2).symm)⟩⟩
  have hKcyc' := hKcyc
  obtain ⟨k0, hk0⟩ := IsCyclic.exists_ofOrder_eq_natCard (α := ↥K)
  have hρinj : Function.Injective (conjOnNormalized P hKnP) := by
    rw [injective_iff_map_eq_one]
    intro b hb
    have h11 : (b : G) = 1 := by
      refine hfaith (b : G) b.2 ?_
      intro x hx
      have h12 := congrArg (fun (f : MulAut ↥P) => ((f ⟨x, hx⟩ : ↥P) : G)) hb
      have h13 : (b : G) * x * (b : G)⁻¹ = x := by
        simpa [conjOnNormalized_apply_coe] using h12
      have hc : (b : G) * x = x * (b : G) := mul_inv_eq_iff_eq_mul.mp h13
      rw [mul_assoc, ← hc, inv_mul_cancel_left]
    exact Subtype.ext (by simpa using h11)
  have hord : orderOf (conjOnNormalized P hKnP k0) = Nat.card ↥K := by
    rw [orderOf_injective _ hρinj k0, hk0]
  have hrank : elementaryAbelianPRank p ↥P ≤ 2 := by
    by_contra hcon
    have h3le : 3 ≤ elementaryAbelianPRank p ↥P := by omega
    have hApg : IsPGroup p ↥A := by
      intro a
      exact ⟨1, Subtype.ext (by simpa using hAea.pow_eq_one a.2)⟩
    obtain ⟨Q', hAQ'⟩ := hApg.exists_le_sylow
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq G Q' Q
    have hA'P : Subgroup.map (MulAut.conj c).toMonoidHom A ≤ P := by
      intro y hy
      obtain ⟨x, hx, hxy⟩ := Subgroup.mem_map.mp hy
      have hxQ' : x ∈ (Q' : Subgroup G) := hAQ' hx
      have h15 : c * x * c⁻¹ ∈ P := by
        rw [← hQ, ← hc, Sylow.coe_subgroup_smul]
        simpa using Subgroup.smul_mem_pointwise_smul x (MulAut.conj c) (Q' : Subgroup G) hxQ'
      rw [← hxy]
      simpa using h15
    have hA'max : Maximal (IsElementaryAbelian p) (Subgroup.map (MulAut.conj c).toMonoidHom A) :=
      maximal_isElementaryAbelian_map _ hAmax
    have hA'card : Nat.card ↥(Subgroup.map (MulAut.conj c).toMonoidHom A) = p ^ 2 := by
      rw [Subgroup.card_map_of_injective (f := (MulAut.conj c).toMonoidHom)
        (MulAut.conj c).injective]
      exact hAcard
    have hEmaxS : Maximal (IsElementaryAbelianSubgroup p)
        ((Subgroup.map (MulAut.conj c).toMonoidHom A).subgroupOf P) :=
      maximal_isElementaryAbelianSubgroup_subgroupOf
        (maximal_isElementaryAbelianSubgroup_iff.mpr
          (maximal_isElementaryAbelian_iff_maximal.mp hA'max)) hA'P
    have hEmax : Maximal (fun (B : Subgroup ↥P) => IsMulCommutative ↥B ∧ ∀ x ∈ B, x ^ p = 1)
        ((Subgroup.map (MulAut.conj c).toMonoidHom A).subgroupOf P) :=
      maximal_isElementaryAbelianSubgroup_iff.mp hEmaxS
    have hEcard :
        Nat.card ↥((Subgroup.map (MulAut.conj c).toMonoidHom A).subgroupOf P) = p ^ 2 := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hA'P).toEquiv]
      exact hA'card
    have hb := orderOf_dvd_sub_one_of_coprime_of_maximal_plane hpp hpodd hPp hEmax hEcard h3le
      (B := ⊤) (b := conjOnNormalized P hKnP k0) (Subgroup.mem_top _) (by rw [hord]; exact hcop)
    rw [hord] at hb
    exact hKnd hb
  have hMOS : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsyl : _root_.CFSG.FeitThompson.Prep06.IsSylowIn p P ⊤ := by
    refine ⟨le_top, ?_⟩
    rw [Subgroup.card_top, ← hQ]
    exact Q.card_eq_multiplicity
  obtain ⟨B, C, hBP, hCP, hBC, hBcard, hBnab, hBexp, hCne, hCcyc, hCZ', hBCinf, hBCcoe,
      hBCcard⟩ :=
    CFSG.FeitThompson.Proofs.FPL_low_rank_sylow_central_product h₄ G hMOS p hpp hpodd P hsyl hrank hPnab
  have hCcard : Nat.card ↥C = p := by
    have hdvd : Nat.card ↥C ∣ p := by
      rw [← hZccard]; exact Subgroup.card_dvd_of_le hCZ'
    rcases (Nat.Prime.eq_one_or_self_of_dvd hpp _ hdvd) with h | h
    · exact absurd (Subgroup.card_eq_one.mp h) hCne
    · exact h
  have hCB : C ≤ B := by
    have h16 : B ⊓ C = C := Subgroup.eq_of_le_of_card_ge inf_le_right (by rw [hCcard, hBCcard])
    rw [← h16]; exact inf_le_left
  have hPB : P = B := le_antisymm (by rw [← hBC]; exact sup_le le_rfl hCB) hBP
  refine ⟨hpp, hpodd, hZcZ₀, hZccard, hrank, by rw [hPB]; exact hBcard, ?_, hfaith, hcop, ?_⟩
  · intro x hx
    exact hBexp x (by rw [← hPB]; exact hx)
  · intro k hk z hz
    have h17 := (Subgroup.mem_centralizer_iff.mp (hZcCK hz)) k hk
    rw [mul_assoc, ← h17, inv_mul_cancel_left]

end

end CFSG.FeitThompson.Proofs
