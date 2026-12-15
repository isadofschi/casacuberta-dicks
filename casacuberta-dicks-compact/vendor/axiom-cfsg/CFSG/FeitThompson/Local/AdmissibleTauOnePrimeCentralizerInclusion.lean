/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AdmissibleTauOnePrimeCentralizerInclusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SolvableSubgroupSolvable
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AdmissibleTauOneDisplacementContradiction
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.ControlledPlaneCentralizersPrimeCore
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NormalBetaSylowControlsFittingPrimes
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementExistsNontrivial
import CFSG.FeitThompson.Local.SigmaCoreConjugateTrivialExceptionalPlane
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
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
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

theorem le_centralizer_of_isMinimalOddSimple_of_forall_prime
    (hd : _root_.CFSG.FeitThompson.Statements.FTS_admissible_tau_one_displacement_contradiction.{u})
    {G : Type u} [Group G] [Finite G] (hG : Prep06.IsMinimalOddSimple G)
    {M E : Subgroup G} (hM : M ∈ Prep06.maximalSubgroups G) (hEM : E ≤ M)
    (hsup : sigmaCore M ⊔ E = M) (hinf : sigmaCore M ⊓ E = ⊥)
    {p r : ℕ} (hp : p.Prime) (hr : r.Prime) (hpτ : p ∈ tau1Primes M)
    {P R : Subgroup G} (hPE : P ≤ E) (hPcard : Nat.card ↥P = p)
    (hRCE : R ≤ E ⊓ centralizer (P : Set G)) (hRcard : Nat.card ↥R = r)
    (hadm : r ∈ tau1Primes M →
      Prep06.alphaCoreIn M ⊓ centralizer (P : Set G) ≤
        Prep06.alphaCoreIn M ⊓ centralizer (R : Set G) →
      Prep06.alphaCoreIn M ⊓ centralizer (P : Set G) =
        Prep06.alphaCoreIn M ⊓ centralizer (R : Set G))
    (hcop : (Nat.card ↥(sigmaCore M)).Coprime (Nat.card ↥E))
    {C : Subgroup G} (hCS : C ≤ sigmaCore M ⊓ centralizer (P : Set G))
    (hRC : R ≤ normalizer (C : Set G))
    (hdisj : ∀ q : ℕ, q.Prime → q ∣ Nat.card ↥C →
      q ∈ alphaPrimes ↥M ∨
        Prep06.alphaCoreIn M ⊓ centralizer (P : Set G) ≤
          Prep06.alphaCoreIn M ⊓ centralizer (R : Set G)) :
    C ≤ centralizer (R : Set G) := by
  have hfin : Fintype G := Fintype.ofFinite G
  have hM' : IsCoatom M := hM
  have := hG.simple
  have hRE : R ≤ E := hRCE.trans inf_le_left
  have hRM : R ≤ M := hRE.trans hEM
  have hCsig : C ≤ sigmaCore M := hCS.trans inf_le_left
  have hCM : C ≤ M := hCsig.trans (sigmaCore_le M)
  have hMsolv : Group.IsSolvable ↥M := hG.solvable M hM'.1
  have hsolv : Group.IsSolvable ↥(C ⊔ R : Subgroup G) :=
    @isSolvable_of_le _ _ _ _ (sup_le hCM hRM) hMsolv
  have hcopCR : (Nat.card ↥C).Coprime (Nat.card ↥R) :=
    (Nat.Coprime.coprime_dvd_left (Subgroup.card_dvd_of_le hCsig) hcop).coprime_dvd_right
      (Subgroup.card_dvd_of_le hRE)
  obtain ⟨T, hT, hNT⟩ := exists_isCoatom_ge_of_ne_top
    (normalizer_ne_top_of_natCard_eq_prime hG.nonabelian hp hPcard)
  have key : ∀ q : ℕ, q.Prime → ∃ V : Subgroup G, V ≤ C ∧
      Nat.card ↥V = q ^ (Nat.card ↥C).factorization q ∧ V ≤ centralizer (R : Set G) := by
    intro q hq
    obtain ⟨V, hVsyl, -, hRV⟩ := exists_isSylowSubgroupOf_ge_le_normalizer (D := C) (A := R)
      (Q := ⊥) hsolv hRC hcopCR hq bot_le
      (by rw [Subgroup.normalizer_eq_top]; exact le_top) (IsPGroup.of_card (n := 0) (by simp))
    obtain ⟨hVC, hVcard⟩ := isSylowSubgroupOf_iff.1 hVsyl
    by_cases hcomm : (⁅V, R⁆ : Subgroup G) = ⊥
    · exact ⟨V, hVC, hVcard, Subgroup.commutator_eq_bot_iff_le_centralizer.1 hcomm⟩
    ·
      exact absurd (hd G hG M E hM hEM hsup hinf p r q ((Nat.card ↥C).factorization q) hp hr hq
        hpτ P R V T hPE hPcard hRCE hRcard (hVC.trans hCS) hVcard hRV hcomm hT hNT hadm
        (hdisj q hq (by
          have hVne : V ≠ ⊥ := by
            intro h
            exact hcomm (by rw [h]; simp)
          have hane : (Nat.card ↥C).factorization q ≠ 0 := by
            intro h
            exact hVne (Subgroup.card_eq_one.1 (by rw [hVcard, h, pow_zero]))
          exact dvd_trans (dvd_pow_self q hane) (hVcard ▸ Subgroup.card_dvd_of_le hVC)))) id
  have hS : C ⊓ centralizer (R : Set G) = C := by
    refine eq_of_le_of_forall_pow_factorization_dvd inf_le_left fun q hq => ?_
    obtain ⟨V, hVC, hVcard, hVR⟩ := key q hq
    exact hVcard ▸ Subgroup.card_dvd_of_le (le_inf hVC hVR)
  exact hS.ge.trans inf_le_right

theorem FTS_admissible_tau_one_prime_centralizer_inclusion
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u} := by
  intro G _ _ hG M E hM hEM hsup hinf p r hp hr hpτ P R hPE hPcard hRCE hRcard hadm
  have hd := FTS_admissible_tau_one_displacement_contradiction h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈
  have hM' : IsCoatom M := hM
  have := hG.simple
  have hG2 : IsOddOrderMinimalSimple G := ⟨hG.odd, hG.simple, hG.nonabelian, hG.solvable⟩
  obtain ⟨hHallOf, -, -⟩ := h₁ G hG2 M hM'
  have hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E :=
    ⟨hsup, le_normalizer_sigmaCore M, disjoint_iff.2 hinf⟩
  have hcop : (Nat.card ↥(sigmaCore M)).Coprime (Nat.card ↥E) :=
    (isHallOf_and_coprime_of_isInternalSemidirectProduct hHallOf hEM hsd).2
  have hRE : R ≤ E := hRCE.trans inf_le_left
  have hRM : R ≤ M := hRE.trans hEM
  have hRcP : R ≤ centralizer (P : Set G) := hRCE.trans inf_le_right
  have hRnormCP : R ≤ normalizer ((centralizer (P : Set G) : Subgroup G) : Set G) := fun x hx =>
    le_normalizer (hRcP hx)
  have hAS : Prep06.alphaCoreIn M ≤ sigmaCore M := by
    rw [Prep06.alphaCoreIn_eq]
    exact map_subtype_alphaCore_le_sigmaCore hG.nonabelian hG.odd hG.solvable hM'
  have hRnormA : R ≤ normalizer ((Prep06.alphaCoreIn M : Subgroup G) : Set G) := by
    rw [Prep06.alphaCoreIn_eq]
    exact hRM.trans (le_normalizer_map_subtype_of_normal (alphaCore_normal ↥M))
  have hstage1 : Prep06.alphaCoreIn M ⊓ centralizer (P : Set G) ≤
      Prep06.alphaCoreIn M ⊓ centralizer (R : Set G) := by
    refine le_inf inf_le_left ?_
    refine le_centralizer_of_isMinimalOddSimple_of_forall_prime hd hG hM hEM hsup hinf hp hr hpτ
      hPE hPcard hRCE hRcard hadm hcop (le_inf (inf_le_left.trans hAS) inf_le_right)
      (fun x hx => normalizer_inf_le_normalizer_inf _ _ ⟨hRnormA hx, hRnormCP hx⟩) ?_
    intro q hq hqd
    refine Or.inl ?_
    have hdvd : q ∣ Nat.card ↥(Prep06.alphaCoreIn M) :=
      hqd.trans (Subgroup.card_dvd_of_le inf_le_left)
    have hcard : Nat.card ↥(Prep06.alphaCoreIn M) = Nat.card ↥(alphaCore ↥M) := by
      rw [Prep06.alphaCoreIn_eq]
      exact Subgroup.card_map_of_injective (K := alphaCore ↥M) M.subtype_injective
    rw [hcard] at hdvd
    exact primeFactors_natCard_alphaCore_subset ↥M
      (Nat.mem_primeFactors.2 ⟨hq, hdvd, Nat.card_pos.ne'⟩)
  refine le_inf inf_le_left ?_
  refine le_centralizer_of_isMinimalOddSimple_of_forall_prime hd hG hM hEM hsup hinf hp hr hpτ
    hPE hPcard hRCE hRcard hadm hcop le_rfl
    (fun x hx => normalizer_inf_le_normalizer_inf _ _
      ⟨hRM.trans (le_normalizer_sigmaCore M) hx, hRnormCP hx⟩)
    (fun q _ _ => Or.inr hstage1)

end

end CFSG.FeitThompson.Proofs
