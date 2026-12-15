/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIExtendedSupportTI.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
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
import CFSG.FeitThompson.Local.NonTypeISigmaCoreIdentities
import CFSG.FeitThompson.Local.PConfigurationKappaFactors
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ResidualExteriorPowerTI
import CFSG.FeitThompson.Local.SigmaOvergroupConjugacy
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.TypeIIIVExtendedDadeSupport
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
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
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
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
public import Mathlib.Logic.Equiv.Fintype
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson

universe u

variable {G : Type*} [Group G] [Finite G] {M E W₁ W₂ : Subgroup G}

theorem coe_sup_E_W₁ (hc : IsWitnessedPConfiguration M E W₁ W₂) :
    ((E ⊔ W₁ : Subgroup G) : Set G) = (E : Set G) * (W₁ : Set G) :=
  Subgroup.coe_mul_of_right_le_normalizer_left E W₁ hc.le_normalizer_E

theorem isInternalSemidirectProduct_E_sup_W₁ (hc : IsWitnessedPConfiguration M E W₁ W₂) :
    FreeCore.IsInternalSemidirectProduct (E ⊔ W₁) E W₁ where
  sup_eq := rfl
  le_normalizer := sup_le le_normalizer hc.le_normalizer_E
  disjoint := disjoint_iff.2 (le_bot_iff.1
    (le_trans (inf_le_inf_right W₁ hc.le_commutator_E) hc.disjoint_commutator_W₁.le_bot))

theorem sigmaCore_inf_sup_E_W₁ (hc : IsWitnessedPConfiguration M E W₁ W₂)
    (hHS : (hallCore ↥M).map M.subtype = sigmaCore M) : sigmaCore M ⊓ (E ⊔ W₁) = ⊥ := by
  refine le_bot_iff.1 fun x hx => ?_
  obtain ⟨hxH, hxEW⟩ := Subgroup.mem_inf.1 hx
  rw [← SetLike.mem_coe, coe_sup_E_W₁ hc] at hxEW
  obtain ⟨e, he, w, hw, rfl⟩ := Set.mem_mul.1 hxEW
  rw [← hHS] at hxH
  have hxM' : e * w ∈ (⁅M, M⁆ : Subgroup G) := hc.hallCore_le_commutator hxH
  have hwM' : w ∈ (⁅M, M⁆ : Subgroup G) := by
    have hrw : w = e⁻¹ * (e * w) := by group
    rw [hrw]
    exact mul_mem (inv_mem (hc.le_commutator_E he)) hxM'
  have hw1 : w = 1 :=
    Subgroup.mem_bot.1 (hc.disjoint_commutator_W₁.le_bot (Subgroup.mem_inf.2 ⟨hwM', hw⟩))
  have heH : e ∈ (hallCore ↥M).map M.subtype := by rw [hw1, mul_one] at hxH; exact hxH
  have he1 : e = 1 :=
    Subgroup.mem_bot.1 (hc.disjoint_hallCore_E.le_bot (Subgroup.mem_inf.2 ⟨heH, he⟩))
  simp [he1, hw1]

theorem isInternalSemidirectProduct_sigmaCore_sup_E_W₁
    (hc : IsWitnessedPConfiguration M E W₁ W₂)
    (hHS : (hallCore ↥M).map M.subtype = sigmaCore M) :
    FreeCore.IsInternalSemidirectProduct M (sigmaCore M) (E ⊔ W₁) where
  sup_eq := by rw [← hHS, ← sup_assoc, hc.sup_hallCore_E, hc.sup_commutator_W₁]
  le_normalizer := le_normalizer_sigmaCore M
  disjoint := disjoint_iff.2 (sigmaCore_inf_sup_E_W₁ hc hHS)

theorem mem_sigmaCore_of_isConj [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) {a y : G} (ha : a ∈ sigmaCore M) (hy : y ∈ M) (hconj : IsConj a y) :
    y ∈ sigmaCore M := by
  rw [mem_sigmaCore_iff_primeFactors_orderOf hna hodd hsolv hM hy, ← orderOf_eq_of_isConj hconj]
  exact primeFactors_orderOf_subset_sigmaPrimes ha

theorem mem_of_conj_mem_hallCoreSharp (hTI : IsTIWithNormalizer (fittingRawSharp M) M)
    {a b g : G} (ha : a ∈ hallCoreSharp M) (hb : b ∈ hallCoreSharp M) (hg : g⁻¹ * a * g = b) :
    g ∈ M :=
  mem_of_conj_mem_of_isTIWithNormalizer hTI (hallCoreSharp_subset_fittingRawSharp M ha)
    (hg ▸ hallCoreSharp_subset_fittingRawSharp M hb)

theorem mem_of_conj_mem_conjUnion (hc : IsWitnessedPConfiguration M E W₁ W₂)
    {a b g : G} (ha : a ∈ Prep09.conjUnion M (cyclicTIset W₁ W₂))
    (hb : b ∈ Prep09.conjUnion M (cyclicTIset W₁ W₂)) (hg : g⁻¹ * a * g = b) : g ∈ M := by
  obtain ⟨m, hm, v, hv, rfl⟩ := mem_mixedConj.1 ha
  obtain ⟨n, hn, w, hw, rfl⟩ := mem_mixedConj.1 hb
  have ht : (m * g * n⁻¹)⁻¹ * v * (m * g * n⁻¹) = w := by
    calc (m * g * n⁻¹)⁻¹ * v * (m * g * n⁻¹)
        = n * (g⁻¹ * (m⁻¹ * v * m) * g) * n⁻¹ := by group
      _ = n * (n⁻¹ * w * n) * n⁻¹ := by rw [hg]
      _ = w := by group
  have htM : m * g * n⁻¹ ∈ M := hc.le_M_sup_W₁_W₂
    (mem_of_conj_mem_of_isTIWithNormalizer hc.isTIWithNormalizer_cyclicTIset hv (ht ▸ hw))
  have hgeq : g = m⁻¹ * (m * g * n⁻¹) * n := by group
  rw [hgeq]
  exact mul_mem (mul_mem (inv_mem hm) htM) hn

omit [Finite G] in
theorem conj_mem_conjUnion {a m : G} (ha : a ∈ Prep09.conjUnion M (cyclicTIset W₁ W₂))
    (hm : m ∈ M) : m⁻¹ * a * m ∈ Prep09.conjUnion M (cyclicTIset W₁ W₂) := by
  obtain ⟨n, hn, v, hv, rfl⟩ := Prep09.mem_conjUnion.1 ha
  exact Prep09.mem_conjUnion.2 ⟨n * m, mul_mem hn hm, v, hv, by group⟩

theorem centIn_hallCoreIn_eq (hHS : (hallCore ↥M).map M.subtype = sigmaCore M) (a : G) :
    Prep09.centIn (Prep09.hallCoreIn M) {a} = sigmaCore M ⊓ centralizer ({a} : Set G) := by
  rw [Prep09.centIn_def, Prep09.hallCoreIn_def, hHS]

theorem conj_mem_coreFixedSet_commutator (hHS : (hallCore ↥M).map M.subtype = sigmaCore M)
    {a m : G} (ha : a ∈ Prep09.coreFixedSet (Prep09.hallCoreIn M) (⁅M, M⁆ : Subgroup G))
    (hm : m ∈ M) :
    m⁻¹ * a * m ∈ Prep09.coreFixedSet (Prep09.hallCoreIn M) (⁅M, M⁆ : Subgroup G) := by
  obtain ⟨haM, ha1, hac⟩ := ha
  rw [centIn_hallCoreIn_eq hHS] at hac
  refine ⟨(Subgroup.mem_normalizer_iff''.1 (Subgroup.normalizer_commutator_ge_left M M hm) a).1
    haM, fun hcon => ha1 ?_, ?_⟩
  · have hback : a = m * (m⁻¹ * a * m) * m⁻¹ := by group
    rw [hback, hcon]; group
  · rw [centIn_hallCoreIn_eq hHS]
    exact inf_centralizer_conj_ne_bot (le_normalizer_sigmaCore M hm) hac

omit [Finite G] in
theorem normalizer_eq_and_ti_of_pointwise_fusion {A : Set G} {N : Subgroup G}
    (hne : A.Nonempty) (hstab : ∀ a ∈ A, ∀ m ∈ N, m⁻¹ * a * m ∈ A)
    (hfus : ∀ a ∈ A, ∀ b ∈ A, ∀ g : G, g⁻¹ * a * g = b → g ∈ N) :
    normalizer A = N ∧ ∀ g : G, g ∉ N → A ∩ Prep09.conjSet g A = ∅ := by
  refine ⟨le_antisymm (fun g hg => ?_) (fun m hm => ?_), fun g hg => ?_⟩
  · obtain ⟨a, ha⟩ := hne
    exact hfus a ha _ ((Subgroup.mem_set_normalizer_iff''.1 hg a).1 ha) g rfl
  · refine Subgroup.mem_set_normalizer_iff''.2 fun x => ⟨fun hx => hstab x hx m hm, fun hx => ?_⟩
    have h := hstab _ hx m⁻¹ (inv_mem hm)
    simpa [mul_assoc] using h
  · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => hg ?_
    obtain ⟨hxA, a, ha, hax⟩ := hx
    exact hfus a ha x (hax ▸ hxA) g hax

theorem FTS_type_II_extended_support_ti
    (h₁ : Statements.FBG_five_type_local_classification.{u})
    (h₂ : Statements.FBG_local_p_core_centralizer.{u})
    (h₃ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FNI_kappa_local_pair.{u})
    (h₅ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₆ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₇ : Statements.FTS_core_centralizing_external_element_dichotomy.{u})
    (h₈ : Statements.FTS_kappa_residual_prime_overgroup_intersection.{u})
    (h₉ : Statements.FTS_outside_sigma_plane_structure.{u}) :
    Statements.FTS_type_II_extended_support_ti.{u} := by
  intro G _ _ hG M E W₁ W₂ hM hII hw A₀ hA₀
  have hsimple : IsSimpleGroup G := hG.isSimpleGroup
  have hc : IsWitnessedPConfiguration M E W₁ W₂ := hw.1.isWitnessedPConfiguration
  have hTIF : IsTIWithNormalizer (fittingRawSharp M) M := hw.1.isTIWithNormalizer_fittingRawSharp
  have hamb5 : CFSG.FeitThompson.Prep05.IsMinimalSimpleOdd G :=
    { odd_natCard := hG.odd_natCard, isSimpleGroup := hG.isSimpleGroup,
      not_isMulCommutative := hG.not_isMulCommutative,
      isSolvable_of_ne_top := hG.isSolvable_of_ne_top }
  have hamb4 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    { odd_natCard := hG.odd_natCard, isSimpleGroup := hG.isSimpleGroup,
      not_isMulCommutative := hG.not_isMulCommutative,
      isSolvable_of_ne_top := hG.isSolvable_of_ne_top }
  have hamb8 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    { odd_natCard := hG.odd_natCard, isSimpleGroup := hG.isSimpleGroup,
      not_isMulCommutative := hG.not_isMulCommutative,
      isSolvable_of_ne_top := hG.isSolvable_of_ne_top }
  have hHS : (hallCore ↥M).map M.subtype = sigmaCore M :=
    ((FPF_non_type_i_sigma_core_identities h₁ h₂ h₃ h₄ h₅ h₆ h₈ h₉ G hamb5 M hM).1 hII).symm
  have hW₁Hall : CFSG.FeitThompson.IsHallPiSubgroup (kappaPrimes M)
      (W₁.subgroupOf M) :=
    (FNI_p_configuration_kappa_factors h₄ h₅ G hamb4 M E W₁ W₂ hM hc).2.1
  have hM'eq : (⁅M, M⁆ : Subgroup G) = sigmaCore M ⊔ E := by rw [← hHS, hc.sup_hallCore_E]
  set A : Set G := Prep09.coreFixedSet (Prep09.hallCoreIn M) (⁅M, M⁆ : Subgroup G) with hAdef
  set V : Set G := Prep09.conjUnion M (cyclicTIset W₁ W₂) with hVdef
  set D : Set G := {y | y ∈ sigmaCore M ⊔ E ∧ y ∉ sigmaCore M ∧
    sigmaCore M ⊓ centralizer ({y} : Set G) ≠ ⊥} with hDdef
  have hresidual := fun (hne : D.Nonempty) =>
    (FTS_residual_exterior_power_ti h₄ h₅ h₇ G hamb8 M W₁ E (sigmaCore M ⊔ E) hM
      ⟨hc.le_M_W₁, hW₁Hall⟩ hc.le_M_E (isInternalSemidirectProduct_sigmaCore_sup_E_W₁ hc hHS)
      (isInternalSemidirectProduct_E_sup_W₁ hc) rfl D hDdef).2 hne
  have hAsplit : ∀ a ∈ A, a ∈ hallCoreSharp M ∨ a ∈ D := by
    intro a ha
    obtain ⟨haM, ha1, hac⟩ := ha
    rw [centIn_hallCoreIn_eq hHS] at hac
    by_cases hS : a ∈ sigmaCore M
    · exact Or.inl (mem_hallCoreSharp.2 ⟨by rw [hHS]; exact hS, ha1⟩)
    · exact Or.inr ⟨hM'eq ▸ haM, hS, hac⟩
  have hfusA : ∀ a ∈ A, ∀ b ∈ A, ∀ g : G, g⁻¹ * a * g = b → g ∈ M := by
    intro a ha b hb g hg
    have haM' : a ∈ (⁅M, M⁆ : Subgroup G) := ha.1
    have hbM' : b ∈ (⁅M, M⁆ : Subgroup G) := hb.1
    have hconj : IsConj a b := isConj_iff.2 ⟨g⁻¹, by rw [← hg]; group⟩
    rcases hAsplit a ha with haH | haD
    · rcases hAsplit b hb with hbH | hbD
      · exact mem_of_conj_mem_hallCoreSharp hTIF haH hbH hg
      · exact absurd (mem_sigmaCore_of_isConj hG.not_isMulCommutative hG.odd_natCard
          hG.isSolvable_of_ne_top hM (by rw [← hHS]; exact (mem_hallCoreSharp.1 haH).1)
          (Subgroup.commutator_le_self M hbM') hconj) hbD.2.1
    · rcases hAsplit b hb with hbH | hbD
      · exact absurd (mem_sigmaCore_of_isConj hG.not_isMulCommutative hG.odd_natCard
          hG.isSolvable_of_ne_top hM (by rw [← hHS]; exact (mem_hallCoreSharp.1 hbH).1)
          (Subgroup.commutator_le_self M haM') hconj.symm) haD.2.1
      · exact (hresidual ⟨a, haD⟩).2.2.1 a haD b hbD g hg
  have hA₀eq : A₀ = A ∪ V := hA₀
  have hfus : ∀ a ∈ A₀, ∀ b ∈ A₀, ∀ g : G, g⁻¹ * a * g = b → g ∈ M := by
    intro a ha b hb g hg
    have hconj : IsConj a b := isConj_iff.2 ⟨g⁻¹, by rw [← hg]; group⟩
    rw [hA₀eq] at ha hb
    rcases ha with ha | ha
    · rcases hb with hb | hb
      · exact hfusA a ha b hb g hg
      · exact absurd hconj.symm (not_isConj_mixedConj_commutator hc hb ha.1)
    · rcases hb with hb | hb
      · exact absurd hconj (not_isConj_mixedConj_commutator hc ha hb.1)
      · exact mem_of_conj_mem_conjUnion hc ha hb hg
  have hstab : ∀ a ∈ A₀, ∀ m ∈ M, m⁻¹ * a * m ∈ A₀ := by
    intro a ha m hm
    rw [hA₀eq] at ha ⊢
    rcases ha with ha | ha
    · exact Or.inl (conj_mem_coreFixedSet_commutator hHS ha hm)
    · exact Or.inr (conj_mem_conjUnion ha hm)
  have hne : A₀.Nonempty := by
    obtain ⟨w, hw2⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hc.ne_bot_W₂
    have hw1 : (w : G) ≠ 1 := by simpa using hw2
    have hwS : (w : G) ∈ sigmaCore M := hHS ▸ hc.le_hallCore_W₂ w.2
    refine ⟨(w : G), ?_⟩
    rw [hA₀eq]
    refine Or.inl ⟨hM'eq ▸ (le_sup_left : sigmaCore M ≤ sigmaCore M ⊔ E) hwS, hw1, ?_⟩
    rw [centIn_hallCoreIn_eq hHS]
    exact (Subgroup.ne_bot_iff_exists_ne_one).2
      ⟨⟨(w : G), Subgroup.mem_inf.2 ⟨hwS, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 rfl⟩⟩,
        by simpa using hw1⟩
  have hsubset : A₀ ⊆ (M : Set G) \ {1} := by
    rw [hA₀eq]
    refine Set.union_subset (fun a ha => ⟨Subgroup.commutator_le_self M ha.1, ha.2.1⟩)
      fun a ha => ⟨mixedConj_subset hc.le_M_sup_W₁_W₂ ha, fun h1 => ?_⟩
    exact one_notMem_mixedConj M W₁ W₂ (by rw [← Set.mem_singleton_iff.1 h1]; exact ha)
  obtain ⟨hnorm, hdisj⟩ := normalizer_eq_and_ti_of_pointwise_fusion hne hstab hfus
  refine ⟨hHS, hne, hsubset, hnorm, hdisj, hfus, fun a ha => ?_⟩
  have hle : centralizer ({a} : Set G) ≤ M := by
    intro g hg
    refine hfus a ha a ha g ?_
    have hcomm := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hg).symm
    calc g⁻¹ * a * g = g⁻¹ * (a * g) := by group
      _ = g⁻¹ * (g * a) := by rw [hcomm]
      _ = a := by group
  rw [Prep09.centIn_def, inf_eq_right.2 hle]

end

end CFSG.FeitThompson.Proofs
