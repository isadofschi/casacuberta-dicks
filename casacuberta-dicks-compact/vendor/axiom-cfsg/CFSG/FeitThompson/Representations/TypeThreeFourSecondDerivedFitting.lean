/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeThreeFourSecondDerivedFitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
public import CFSG.FeitThompson.Foundations.QuotientOrderByNormal
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FixedFreeComplementNilpotentSections
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.NormalKernelSectionOrderBound
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.QuadraticActionsDescendSections
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
import CFSG.FeitThompson.Local.TypeIIIIVChiefData
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.FittingSplitsOverHallCore
public import CFSG.FeitThompson.OddOrder.TypeIIIVCoreAbelianizationBound
public import CFSG.FeitThompson.Representations.AbelianizationLayerUniformCoherent
public import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
public import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearFrobeniusLayerCoherence
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.QuotientFrobeniusLinearLayerCoherence
public import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
import CFSG.FeitThompson.Representations.TypeIIIAndIVWeightedNormalFamily
import CFSG.FeitThompson.Representations.TypeIIIIVChiefLayerNoncoherence
import CFSG.FeitThompson.Representations.TypeIIIIVProperCoherentIndexBound
import CFSG.FeitThompson.Representations.TypeIIIVLocalCharacterConstants
import CFSG.FeitThompson.Representations.TypeVMaximalExclusion
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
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
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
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
public import Mathlib.LinearAlgebra.Determinant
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
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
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
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Setoid.Partition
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

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup NormalInducedFamily WeightedFeitExtension CFSG.FeitThompson.Prep05

universe u

variable {G : Type*} [Group G] [Finite G] {M U W₁ W₂ : Subgroup G}

omit [Finite G] in
theorem subgroupOf_commutator_commutator (M : Subgroup G) :
    (⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆).subgroupOf M
      = ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆ := by
  rw [← commutator_subgroupOf_eq (Subgroup.commutator_le_self M), subgroupOf_commutator_self]

omit [Finite G] in
theorem map_subtype_commutator_derivedOf (M : Subgroup G) :
    Subgroup.map M.subtype ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆
      = ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ := by
  rw [Subgroup.map_commutator, CFSG.FeitThompson.Prep06.map_subtype_derivedOf]

omit [Finite G] in
theorem relIndex_commutator_commutator_eq (M : Subgroup G) :
    (⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆).relIndex (⁅M, M⁆ : Subgroup G)
      = (⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆).relIndex
          (CFSG.FeitThompson.Prep06.derivedOf M) := by
  rw [← Subgroup.relIndex_subgroupOf (Subgroup.commutator_le_self M),
    subgroupOf_commutator_commutator, subgroupOf_commutator_self]

theorem commutator_derivedOf_le_fittingRaw (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆ ≤ fittingRaw ↥M := by
  refine (Subgroup.map_le_map_iff_of_injective M.subtype_injective).1 ?_
  rw [map_subtype_commutator_derivedOf]
  exact hc.commutator_commutator_le_fittingRaw

theorem relIndex_fittingRaw_derivedOf (hc : IsWitnessedPConfiguration M U W₁ W₂)
    (hsemi₁ : FreeCore.IsInternalSemidirectProduct M (hallCoreOf M) (U ⊔ W₁))
    (hsemi₂ : FreeCore.IsInternalSemidirectProduct (U ⊔ W₁) U W₁)
    (hdir : IsInternalDirectProduct (fittingOf M) (hallCoreOf M)
      (centralizerIn U (hallCoreOf M))) :
    (fittingRaw ↥M).relIndex (CFSG.FeitThompson.Prep06.derivedOf M)
      = (centralizerIn U (hallCoreOf M)).relIndex U := by
  have h := Subgroup.relIndex_mul_index (fittingRaw_le_derivedOf hc)
  rw [index_fittingRaw_eq_mul hsemi₁ hsemi₂ hdir, index_derivedOf hc] at h
  exact Nat.eq_of_mul_eq_mul_right Nat.card_pos (by rw [h]; ring)

theorem commutator_commutator_lt (hc : IsWitnessedPConfiguration M U W₁ W₂)
    (hsolvM : Group.IsSolvable ↥M) :
    ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆
      < CFSG.FeitThompson.Prep06.derivedOf M := by
  refine commutator_lt_self_of_ne_bot (H := CFSG.FeitThompson.Prep06.derivedOf M) fun hbot => ?_
  refine hc.ne_bot_commutator ?_
  rw [← CFSG.FeitThompson.Prep06.map_subtype_derivedOf M, hbot, Subgroup.map_bot]

omit [Finite G] in
theorem no_strict_between_of_isChiefLayer {H₀ : Subgroup G}
    (hlayer : IsChiefLayer M H₀ (hallCoreOf M)) :
    ∀ H₁ : Subgroup G, M ≤ normalizer (H₁ : Set G) →
      ¬ (H₀ < H₁ ∧ H₁ < hallCoreOf M) := by
  intro H₁ hH₁ ⟨hlt₁, hlt₂⟩
  rcases hlayer.2.2 H₁ hH₁ hlt₁.le hlt₂.le with h | h
  · exact hlt₁.ne' h
  · exact hlt₂.ne h

omit [Finite G] in
theorem odd_relIndex_of_odd (hodd : Odd (Nat.card G)) (M : Subgroup G) (D F : Subgroup ↥M) :
    Odd (D.relIndex F) := by
  rw [← natCard_quotient_subgroupOf D F]
  exact odd_natCard_quotient _ (odd_natCard_subgroup (odd_natCard_subgroup hodd M) F)

theorem eq_one_of_bound {a q t : ℕ} (hq : Nat.Prime q) (hqodd : Odd q) (haodd : Odd a)
    (hdvd : q ∣ a - 1) (ht : 1 < t) (hbound : a * t ≤ 2 * q * t + 1) : a = 1 := by
  by_contra hane
  have ha1 : 1 < a := by rcases haodd with ⟨k, hk⟩; omega
  have h2 : 2 ∣ a - 1 := by rcases haodd with ⟨k, hk⟩; omega
  have h2q : 2 * q ∣ a - 1 := (Nat.coprime_two_left.mpr hqodd).mul_dvd_of_dvd_of_dvd h2 hdvd
  have hq1 : 1 < q := hq.one_lt
  have hle : 2 * q ≤ a - 1 := Nat.le_of_dvd (by omega) h2q
  have hmul : (2 * q + 1) * t ≤ a * t := Nat.mul_le_mul_right t (by omega)
  have h3 : 2 * q * t + t ≤ 2 * q * t + 1 :=
    le_trans (le_trans (by ring_nf; omega) hmul) hbound
  omega

theorem dvd_relIndex_sub_one (hW₁ : W₁ ≤ M)
    (hfree : FrobeniusQuotientLayer.FixesOnlyCommutatorCoset (CFSG.FeitThompson.Prep06.derivedOf M)
      (W₁.subgroupOf M))
    (hFK : fittingRaw ↥M ≤ CFSG.FeitThompson.Prep06.derivedOf M) :
    Nat.card ↥W₁ ∣
      (⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆).relIndex
        (fittingRaw ↥M) - 1 := by
  classical
  set K : Subgroup ↥M := CFSG.FeitThompson.Prep06.derivedOf M with hK
  have hKn : K.Normal := by rw [hK, CFSG.FeitThompson.Prep06.derivedOf_eq]; infer_instance
  set D : Subgroup ↥M := ⁅K, K⁆ with hD
  have hDn : D.Normal := by rw [hD]; infer_instance
  set F : Subgroup ↥M := fittingRaw ↥M with hF
  have hFn : F.Normal := fittingRaw_normal ↥M
  set B : Subgroup ↥M := W₁.subgroupOf M with hB
  have hinv : IsInvariantSubgroup (conjSubgroupAut F B) (D.subgroupOf F) :=
    isInvariantSubgroup_subgroupOf_conjSubgroupAut
  have hcard : Nat.card ↥B = Nat.card ↥W₁ := natCard_subgroupOf_eq_of_le hW₁
  rw [← natCard_quotient_subgroupOf D F, ← hcard]
  refine natCard_dvd_natCard_sub_one_of_mulAut hinv.quotientAut ?_
  intro x hx a hfix
  by_contra ha
  obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective (s := D.subgroupOf F) x
  rw [hinv.quotientAut_mk, QuotientGroup.eq, mem_subgroupOf] at hfix
  have hu1 : ((a : ↥M))⁻¹ ≠ 1 := by
    intro hcon
    exact ha (Subtype.ext (by simpa using inv_eq_one.1 hcon))
  have hco : ((((conjSubgroupAut F B) a) y : ↥F) : ↥M) = (a : ↥M) * (y : ↥M) * (a : ↥M)⁻¹ :=
    coe_conjSubgroupAut_apply a y
  have hmem : ((y : ↥M))⁻¹ * (((a : ↥M)⁻¹)⁻¹ * (y : ↥M) * ((a : ↥M))⁻¹) ∈ D := by
    have h := D.inv_mem hfix
    simp only [Subgroup.coe_mul, InvMemClass.coe_inv, hco] at h
    convert h using 1
    group
  have hyD : (y : ↥M) ∈ D :=
    QuotientFrobeniusNoncoherent.mem_commutator_of_fixesOnlyCommutatorCoset hfree
      (B.inv_mem a.2) hu1 (hFK y.2) hmem
  exact hx (by rw [QuotientGroup.eq_one_iff, mem_subgroupOf]; exact hyD)

open scoped Classical in
theorem hasCoherentMap_indFamKer_commutator {G : Type u} [Group G] [Fintype G]
    (h₁ : CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₂ : CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (hG : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G) {M U W₁ W₂ : Subgroup G}
    (hM : IsCoatom M) (htype : IsTypeIII M ∨ IsTypeIV M)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    CFSG.FeitThompson.Prep06.HasCoherentMap M W₁ W₂
      (CFSG.FeitThompson.Prep06.indFamKer M (CFSG.FeitThompson.Prep06.derivedOf M)
        ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆) := by
  classical
  have hfinG : Finite G := Finite.of_fintype G
  have hKn : (CFSG.FeitThompson.Prep06.derivedOf M).Normal := by
    rw [CFSG.FeitThompson.Prep06.derivedOf_eq]; infer_instance
  have hKs : Group.IsSolvable ↥(CFSG.FeitThompson.Prep06.derivedOf M) := by
    rw [CFSG.FeitThompson.Prep06.derivedOf_eq]
    have hsolvM : Group.IsSolvable ↥M := hG.solvable M hM.1
    infer_instance
  obtain ⟨hchar, hstar, hstarne, horth, htauC, ⟨R, hR, hRR⟩, -⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_weighted_normal_family h₁ h₂ G hG M U W₁ W₂ hM htype hc
      _ rfl
  have hfin :
      (CFSG.FeitThompson.Prep06.indFamNonprincipal M (CFSG.FeitThompson.Prep06.derivedOf M)).Finite := by
    rw [← kerLayerIndFam_bot_eq_indFamNonprincipal M]
    exact finite_kerLayerIndFam
  have hsub := isSubcoherent_of_weighted (M := M) (W₁ := W₁) (W₂ := W₂) hfin
    (fun f hf => ⟨(hchar f hf).1, (hchar f hf).2⟩) hstar hstarne horth htauC hR hRR
  have hStar : (hfin.toFinset : Set (↥M → ℂ))
      = kerLayerIndFam (⊥ : Subgroup ↥M) (CFSG.FeitThompson.Prep06.derivedOf M) := by
    rw [hfin.coe_toFinset, ← subgroupOf_commutator_self M,
      kerLayerIndFam_bot_eq_indFamNonprincipal M, subgroupOf_commutator_self]
  have hprime : IsPrimeCyclicTIHyp (CFSG.FeitThompson.Prep06.derivedOf M) (W₁.subgroupOf M)
      (W₂.subgroupOf M) := hc.isPrimeCyclicTIHyp_subgroupOf hG.odd
  have hfree := hc.fixesOnlyCommutatorCoset_subgroupOf (W₁ := W₁) hG.odd
  have hcoh := QuotientFrobeniusNoncoherent.isCoherent_kerLayerIndFam_commutator_subTauHom
    (E := W₁.subgroupOf M) hsub hStar hprime.mul_eq_univ hfree
  rw [indFamKer_eq_kerLayerIndFam M]
  exact hasCoherentMap_of_isCoherent_subTauHom_of_tau_eq hsub (fun _ => rfl) _ hcoh

theorem fittingRaw_eq_commutator_derivedOf {G : Type u} [Group G] [Finite G]
    (h₁ : CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₂ : CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₃ : CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u})
    (hG : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G) {M U W₁ W₂ : Subgroup G}
    (hM : IsCoatom M) (htype : IsTypeIII M ∨ IsTypeIV M)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    fittingRaw ↥M = ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆ := by
  classical
  have _ : Fintype G := Fintype.ofFinite G
  have hG5 : IsMinimalSimpleOdd G := isMinimalSimpleOdd_of_isMinimalOddSimple hG
  have hsolvM : Group.IsSolvable ↥M := hG5.isSolvable_of_ne_top M hM.1
  obtain ⟨-, hq, -, hqodd, -, -, hsemi₁, hsemi₂, -, -, -, hCU, hdir, -, ⟨H₀, hH₀, hlayer⟩, -⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_chief_data h₃ G hG5 M U W₁ W₂ hM htype hc _ _ rfl rfl
  set D : Subgroup ↥M := ⁅CFSG.FeitThompson.Prep06.derivedOf M, CFSG.FeitThompson.Prep06.derivedOf M⁆ with hD
  set F : Subgroup ↥M := fittingRaw ↥M with hF
  set t : ℕ := (centralizerIn U (hallCoreOf M)).relIndex U with ht
  set a : ℕ := D.relIndex F with ha
  have hDF : D ≤ F := commutator_derivedOf_le_fittingRaw hc
  have hsplit : a * t = D.relIndex (CFSG.FeitThompson.Prep06.derivedOf M) := by
    rw [ha, ht, ← relIndex_fittingRaw_derivedOf hc hsemi₁ hsemi₂ hdir]
    exact Subgroup.relIndex_mul_relIndex D F (CFSG.FeitThompson.Prep06.derivedOf M) hDF
      (fittingRaw_le_derivedOf hc)
  have hDlt : D < CFSG.FeitThompson.Prep06.derivedOf M := commutator_commutator_lt hc hsolvM
  have hNM : (⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆) ≤ M :=
    (Subgroup.commutator_le_self _).trans (Subgroup.commutator_le_self M)
  have hDnormal : D.Normal := by rw [hD, CFSG.FeitThompson.Prep06.derivedOf_eq]; infer_instance
  have hNnorm : M ≤ normalizer ((⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ : Subgroup G)
      : Set G) := by
    have : ((⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆).subgroupOf M).Normal := by
      rw [subgroupOf_commutator_commutator]; exact hDnormal
    exact Subgroup.le_normalizer_of_normal_subgroupOf hNM
  have hNlt : (⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆) < (⁅M, M⁆ : Subgroup G) := by
    have h := (Subgroup.map_lt_map_iff_of_injective M.subtype_injective (f := M.subtype)).2 hDlt
    rwa [map_subtype_commutator_derivedOf, CFSG.FeitThompson.Prep06.map_subtype_derivedOf] at h
  have hcohD := hasCoherentMap_indFamKer_commutator h₁ h₂ hG hM htype hc
  have hbound := CFSG.FeitThompson.Proofs.FPF_type_iii_iv_proper_coherent_index_bound h₁ h₂ h₃ G hG
    M U W₁ W₂ hM htype hc H₀ hlayer.1
    (by rw [CFSG.FeitThompson.Prep06.hallCoreIn_eq, ← hallCoreOf_eq, ← centralizerIn_eq]; exact hH₀)
    (by rw [CFSG.FeitThompson.Prep06.hallCoreIn_eq, ← hallCoreOf_eq]; exact hlayer.2.1)
    (by
      intro H₁ hH₁
      rw [CFSG.FeitThompson.Prep06.hallCoreIn_eq, ← hallCoreOf_eq]
      exact no_strict_between_of_isChiefLayer hlayer H₁ hH₁)
    _ hNnorm hNlt
    (by rw [subgroupOf_commutator_commutator]; exact hcohD)
  rw [CFSG.FeitThompson.Prep06.hallCoreIn_eq, ← hallCoreOf_eq, ← centralizerIn_eq, ← ht,
    relIndex_commutator_commutator_eq, ← hsplit] at hbound
  have hat : 1 < t := one_lt_relIndex_of_lt hCU
  have haodd : Odd a := odd_relIndex_of_odd hG.odd M D F
  have hdvd : Nat.card ↥W₁ ∣ a - 1 :=
    dvd_relIndex_sub_one hc.le_M_W₁ (hc.fixesOnlyCommutatorCoset_subgroupOf hG.odd)
      (fittingRaw_le_derivedOf hc)
  have ha1 : a = 1 := eq_one_of_bound hq hqodd haodd hdvd hat hbound
  exact le_antisymm (Subgroup.relIndex_eq_one.1 (ha ▸ ha1)) hDF

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

universe u

theorem FPF_type_iii_iv_second_derived_fitting
    (h₁ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₂ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₃ : Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    Statements.FPF_type_iii_iv_second_derived_fitting.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc
  have _ : Finite G := Finite.of_fintype G
  have hG5 : IsMinimalSimpleOdd G := isMinimalSimpleOdd_of_isMinimalOddSimple hG
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, hdir, -, -, -⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_chief_data h₃ G hG5 M U W₁ W₂ hM htype hc _ _ rfl rfl
  have hH : CFSG.FeitThompson.Prep06.hallCoreIn M = hallCoreOf M := by
    rw [CFSG.FeitThompson.Prep06.hallCoreIn_eq, hallCoreOf_eq]
  have hF : CFSG.FeitThompson.Prep06.fittingIn M = fittingOf M := by
    rw [CFSG.FeitThompson.Prep06.fittingIn_eq, fittingOf_eq]
  rw [hH, hF]
  refine ⟨?_, ?_, ?_, ?_⟩
  ·
    rw [fittingOf_eq, ← map_subtype_commutator_derivedOf M,
      ← fittingRaw_eq_commutator_derivedOf h₁ h₂ h₃ hG hM htype hc]
  · rw [← centralizerIn_eq]; exact hdir.sup_eq
  · rw [← centralizerIn_eq]; exact hdir.inf_eq_bot
  · rw [← centralizerIn_eq]; exact hdir.commutator_eq_bot

end CFSG.FeitThompson.Proofs

end
