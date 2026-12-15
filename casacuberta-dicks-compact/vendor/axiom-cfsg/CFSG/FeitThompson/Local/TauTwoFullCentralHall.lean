/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauTwoFullCentralHall.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianAmbientTauTwoFitting
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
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
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonabelianAmbientSingleRankTwoPrime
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
import CFSG.FeitThompson.Local.TauTwoAbelianSylowPropagation
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DadeSignalizersCanonicalNormalHall
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G]

theorem coprime_of_forall_prime_not_dvd {a b : ℕ}
    (h : ∀ q : ℕ, q.Prime → q ∣ a → ¬ q ∣ b) : a.Coprime b := by
  rw [Nat.Coprime]
  by_contra hne
  have hp := Nat.minFac_prime hne
  exact h _ hp ((Nat.minFac_dvd _).trans (Nat.gcd_dvd_left a b))
    ((Nat.minFac_dvd _).trans (Nat.gcd_dvd_right a b))

theorem not_dvd_index_of_pow_factorization_dvd {X : Type*} [Group X] [Finite X] {q : ℕ}
    (hq : q.Prime) {K : Subgroup X}
    (hdvd : q ^ (Nat.card X).factorization q ∣ Nat.card ↥K) : ¬ q ∣ K.index := by
  intro hdvdidx
  have hmul : Nat.card ↥K * K.index = Nat.card X := card_mul_index _
  have hidx0 : K.index ≠ 0 := Subgroup.index_ne_zero_of_finite
  have hle : (Nat.card X).factorization q ≤ (Nat.card ↥K).factorization q :=
    (Nat.Prime.pow_dvd_iff_le_factorization hq Nat.card_pos.ne').1 hdvd
  have h1 : 0 < (K.index).factorization q :=
    Nat.Prime.factorization_pos_of_dvd hq hidx0 hdvdidx
  have hfac := Nat.factorization_mul (a := Nat.card ↥K) (b := K.index) Nat.card_pos.ne' hidx0
  rw [hmul] at hfac
  have h2 := congrArg (fun f => f q) hfac
  simp only [Finsupp.coe_add, Pi.add_apply] at h2
  omega

theorem pow_factorization_dvd_natCard_of_isHallPiSubgroup {X : Type*} [Group X] [Finite X]
    {π : Set ℕ} {K : Subgroup X} (hHall : IsHallPiSubgroup π K) {q : ℕ} (hq : q.Prime)
    (hqπ : q ∈ π) : q ^ (Nat.card X).factorization q ∣ Nat.card ↥K := by
  have hidx0 : K.index ≠ 0 := Subgroup.index_ne_zero_of_finite
  have hnd : ¬ q ∣ K.index := fun hdvd =>
    hHall.notMem_of_mem_primeFactors_index q (Nat.mem_primeFactors.2 ⟨hq, hdvd, hidx0⟩) hqπ
  have hmul : Nat.card ↥K * K.index = Nat.card X := card_mul_index _
  have hfac := Nat.factorization_mul (a := Nat.card ↥K) (b := K.index) Nat.card_pos.ne' hidx0
  rw [hmul] at hfac
  have h2 := congrArg (fun f => f q) hfac
  simp only [Finsupp.coe_add, Pi.add_apply] at h2
  rw [Nat.factorization_eq_zero_of_not_dvd hnd] at h2
  refine (Nat.Prime.pow_dvd_iff_le_factorization hq Nat.card_pos.ne').2 ?_
  omega

theorem natCard_subgroupOf_eq_natCard_of_le {H K : Subgroup G} (h : H ≤ K) :
    Nat.card ↥(H.subgroupOf K) = Nat.card ↥H :=
  Nat.card_congr (subgroupOfEquivOfLe h).toEquiv

theorem centerIn_fittingIn_eq_centreIn_mixedFitting [Finite G] (E : Subgroup G) :
    centerIn (fittingIn E) = centreIn (mixedFitting E) := by
  have h1 : fittingIn E = mixedFitting E :=
    (rfl : fittingIn E = map E.subtype (fittingRaw ↥E)).trans (mixedFitting_eq E).symm
  have h2 : centerIn (mixedFitting E) = centreIn (mixedFitting E) :=
    (rfl : centerIn (mixedFitting E)
      = map (mixedFitting E).subtype (center ↥(mixedFitting E))).trans
      (centreIn_eq_map_center _).symm
  rw [h1, h2]

theorem exists_sylow_le_centreIn_mixedFitting
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    [Finite G] (hG : IsOddOrderMinimalSimple G) {M E : Subgroup G} (hM : IsCoatom M)
    (hdecomp : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E)
    {p : ℕ} (hp : p ∈ tauTwoPrimes M) (hpab : ∀ R : Sylow p G, IsMulCommutative ↥(R : Subgroup G))
    {q : ℕ} (hq : q ∈ tauTwoPrimes M) :
    ∃ T : Sylow q G, (T : Subgroup G) ≤ centreIn (mixedFitting E) := by
  have hqp : q.Prime := prime_of_mem_tauTwoPrimes hq
  have : Fact q.Prime := ⟨hqp⟩
  have hFBG : IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  let _ : Fintype G := Fintype.ofFinite G
  have hqab : ∀ R : Sylow q G, IsMulCommutative ↥(R : Subgroup G) :=
    FBG_tau_two_ambient_abelian_propagation h₁ h₂ h₃ h₄ h₅ G hG M hM E hdecomp p hp hpab q hq
  obtain ⟨B, hBE, hBplane⟩ := exists_plane_le_of_isInternalSemidirectProduct hq hdecomp
  have hBp : IsPGroup q ↥B := IsPGroup.of_card hBplane.natCard'
  obtain ⟨T, hBT⟩ := hBp.exists_le_sylow
  refine ⟨T, ?_⟩
  have hsetup : IsAbelianAmbientSetup M q B E (T : Subgroup G) :=
    ⟨hM, hqp, notMem_sigmaPrimes_of_mem_tauTwoPrimes hq, hBE.trans hdecomp.right_le, hBplane,
      hdecomp.right_le, hdecomp, hBE, hqab T, ⟨T, rfl⟩, hBT⟩
  obtain ⟨-, -, -, -, -, hTZ⟩ :=
    FBG_abelian_ambient_tau_two_fitting h₁ h₂ h₃ h₄ G hFBG M q B E (T : Subgroup G) hsetup
  exact hTZ

theorem FBG_tau_two_full_central_hall
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_tau_two_full_central_hall.{u} := by
  intro G _ _ hG M hM E hdecomp p hp hpab E₂ hE₂
  set Z : Subgroup G := centreIn (mixedFitting E) with hZdef
  have hZE : Z ≤ E := (centreIn_le _).trans (mixedFitting_le E)
  have hZab : IsMulCommutative ↥Z := isMulCommutative_centreIn _
  have hEnormZ : E ≤ normalizer ((Z : Subgroup G) : Set G) := by
    rw [hZdef, centreIn_eq]
    refine le_normalizer_inf_centralizer_self_of_le_normalizer ?_
    rw [mixedFitting_eq]
    exact le_normalizer_map_subtype_of_characteristic _ le_normalizer
  have hZnormal : (Z.subgroupOf E).Normal := (normal_subgroupOf_iff_le_normalizer hZE).2 hEnormZ
  have hZfull : ∀ q ∈ tauTwoPrimes M, q ^ (Nat.card G).factorization q ∣ Nat.card ↥Z := by
    intro q hq
    have hqp : q.Prime := prime_of_mem_tauTwoPrimes hq
    have : Fact q.Prime := ⟨hqp⟩
    obtain ⟨T, hTZ⟩ :=
      exists_sylow_le_centreIn_mixedFitting h₁ h₂ h₃ h₄ h₅ hG hM hdecomp hp hpab hq
    calc q ^ (Nat.card G).factorization q = Nat.card ↥(T : Subgroup G) :=
          T.card_eq_multiplicity.symm
      _ ∣ Nat.card ↥Z := card_dvd_of_le hTZ
  have hZGdvd : Nat.card ↥Z ∣ Nat.card G := by
    simpa using card_dvd_of_le (H := Z) (K := (⊤ : Subgroup G)) le_top
  have hEGdvd : Nat.card ↥E ∣ Nat.card G := by
    simpa using card_dvd_of_le (H := E) (K := (⊤ : Subgroup G)) le_top
  have hvZG : ∀ q : ℕ, (Nat.card ↥Z).factorization q ≤ (Nat.card G).factorization q := fun q =>
    (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').2 hZGdvd q
  have hvEG : ∀ q : ℕ, (Nat.card ↥E).factorization q ≤ (Nat.card G).factorization q := fun q =>
    (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').2 hEGdvd q
  have hvGZ : ∀ q ∈ tauTwoPrimes M,
      (Nat.card G).factorization q ≤ (Nat.card ↥Z).factorization q := by
    intro q hq
    exact (Nat.Prime.pow_dvd_iff_le_factorization (prime_of_mem_tauTwoPrimes hq)
      Nat.card_pos.ne').1 (hZfull q hq)
  have hvGE : ∀ q ∈ tauTwoPrimes M,
      (Nat.card G).factorization q ≤ (Nat.card ↥E).factorization q := by
    intro q hq
    refine (Nat.Prime.pow_dvd_iff_le_factorization (prime_of_mem_tauTwoPrimes hq)
      Nat.card_pos.ne').1 ((hZfull q hq).trans (card_dvd_of_le hZE))
  have hE₂E : E₂ ≤ E := hE₂.1
  have hHallE : IsHallPiSubgroup (tauTwoPrimes M) (E₂.subgroupOf E) := hE₂.2
  have hE₂π : ∀ r ∈ (Nat.card ↥E₂).primeFactors, r ∈ tauTwoPrimes M := by
    intro r hr
    refine isPiSubgroup_iff.1 hHallE.isPiSubgroup r ?_
    rwa [natCard_subgroupOf_eq_natCard_of_le hE₂E]
  have hZidx : ∀ q ∈ tauTwoPrimes M, ¬ q ∣ (Z.subgroupOf E).index := by
    intro q hq
    have hqp : q.Prime := prime_of_mem_tauTwoPrimes hq
    refine not_dvd_index_of_pow_factorization_dvd (X := ↥E) hqp ?_
    rw [natCard_subgroupOf_eq_natCard_of_le hZE]
    exact (pow_dvd_pow q ((hvEG q).trans (hvGZ q hq))).trans (Nat.ordProj_dvd _ _)
  have hE₂Z : E₂ ≤ Z := by
    have hn := hZnormal
    have hcop : (Nat.card ↥(E₂.subgroupOf E)).Coprime (Z.subgroupOf E).index := by
      refine coprime_of_forall_prime_not_dvd fun r hr hrdvd => ?_
      refine hZidx r (hE₂π r (Nat.mem_primeFactors.2 ⟨hr, ?_, Nat.card_pos.ne'⟩))
      rwa [natCard_subgroupOf_eq_natCard_of_le hE₂E] at hrdvd
    have hle : E₂.subgroupOf E ≤ Z.subgroupOf E := le_of_coprime_natCard_index hcop
    calc E₂ = map E.subtype (E₂.subgroupOf E) := (map_subgroupOf_eq_of_le hE₂E).symm
      _ ≤ map E.subtype (Z.subgroupOf E) := map_mono hle
      _ = Z := map_subgroupOf_eq_of_le hZE
  have hE₂ab : IsMulCommutative ↥E₂ := isMulCommutative_of_le hE₂Z
  have hE₂full : ∀ q ∈ tauTwoPrimes M, q ^ (Nat.card G).factorization q ∣ Nat.card ↥E₂ := by
    intro q hq
    have hqp : q.Prime := prime_of_mem_tauTwoPrimes hq
    have h1 : q ^ (Nat.card ↥E).factorization q ∣ Nat.card ↥(E₂.subgroupOf E) :=
      pow_factorization_dvd_natCard_of_isHallPiSubgroup hHallE hqp hq
    rw [natCard_subgroupOf_eq_natCard_of_le hE₂E] at h1
    exact (pow_dvd_pow q (hvGE q hq)).trans h1
  have hHallG : IsHallPiSubgroup (tauTwoPrimes M) E₂ := by
    refine ⟨isPiSubgroup_iff.2 hE₂π, fun r hr hrτ => ?_⟩
    exact not_dvd_index_of_pow_factorization_dvd (prime_of_mem_tauTwoPrimes hrτ)
      (hE₂full r hrτ) (Nat.dvd_of_mem_primeFactors hr)
  have hHallZ : IsHallPiSubgroup (tauTwoPrimes M) (E₂.subgroupOf Z) := by
    refine ⟨isPiSubgroup_iff.2 fun r hr =>
        hE₂π r (by rwa [natCard_subgroupOf_eq_natCard_of_le hE₂Z] at hr),
      fun r hr hrτ => ?_⟩
    have hrp : r.Prime := prime_of_mem_tauTwoPrimes hrτ
    refine not_dvd_index_of_pow_factorization_dvd (X := ↥Z) hrp ?_
      (Nat.dvd_of_mem_primeFactors hr)
    rw [natCard_subgroupOf_eq_natCard_of_le hE₂Z]
    exact (pow_dvd_pow r (hvZG r)).trans (hE₂full r hrτ)
  have hEnormE₂ : E ≤ normalizer ((E₂ : Subgroup G) : Set G) := by
    rw [le_normalizer_iff]
    intro g hg x hx
    have hxZ : x ∈ Z := hE₂Z hx
    have hyZ : g * x * g⁻¹ ∈ Z := (mem_normalizer_iff.1 (hEnormZ hg) x).1 hxZ
    have hord : orderOf (g * x * g⁻¹) = orderOf x := by
      have := orderOf_injective (MulAut.conj g).toMonoidHom (MulAut.conj g).injective x
      simpa [MulAut.conj] using this
    have hxdvd : orderOf x ∣ Nat.card ↥E₂ := Subgroup.orderOf_dvd_natCard E₂ hx
    have hYZ : zpowers (g * x * g⁻¹) ≤ Z := (zpowers_le).2 hyZ
    have hYπ : IsPiSubgroup (tauTwoPrimes M) ((zpowers (g * x * g⁻¹)).subgroupOf Z) := by
      refine isPiSubgroup_iff.2 fun r hr => ?_
      rw [natCard_subgroupOf_eq_natCard_of_le hYZ, Nat.card_zpowers, hord] at hr
      exact hE₂π r (Nat.mem_primeFactors.2
        ⟨(Nat.mem_primeFactors.1 hr).1,
          (Nat.dvd_of_mem_primeFactors hr).trans hxdvd, Nat.card_pos.ne'⟩)
    have hle : (zpowers (g * x * g⁻¹)).subgroupOf Z ≤ E₂.subgroupOf Z :=
      hHallZ.le_of_isPiSubgroup hYπ
    have hle' : zpowers (g * x * g⁻¹) ≤ E₂ := by
      calc zpowers (g * x * g⁻¹) = map Z.subtype ((zpowers (g * x * g⁻¹)).subgroupOf Z) :=
            (map_subgroupOf_eq_of_le hYZ).symm
        _ ≤ map Z.subtype (E₂.subgroupOf Z) := map_mono hle
        _ = E₂ := map_subgroupOf_eq_of_le hE₂Z
    exact hle' (mem_zpowers _)
  exact ⟨hE₂Z.trans (le_of_eq (centerIn_fittingIn_eq_centreIn_mixedFitting E).symm), hE₂ab,
    (normal_subgroupOf_iff_le_normalizer hE₂E).2 hEnormE₂, hHallG⟩

end

end CFSG.FeitThompson.Proofs
