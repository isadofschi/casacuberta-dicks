/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypePInnerActionFaithful.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.FittingSubgroupAndNormalSylowHallCore
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.KernelRatioCoefficientLowerBounds
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.NontrivialKernelParameterTriple
import CFSG.FeitThompson.Foundations.NormOneIndexBoundTwoQ
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
import CFSG.FeitThompson.Local.FixedOrderMultiplicativityNormal
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.PCoreLinearAlternativePConfiguration
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
import CFSG.FeitThompson.Representations.CanonicalPiSetComponent
import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FixedPointFreeComplementOrderBounds
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIIIVChiefLayerNoncoherence
import CFSG.FeitThompson.Representations.TypePFittingInducedWitness
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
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
public import Mathlib.Algebra.Ring.GeomSum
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
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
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
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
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
public import Mathlib.Algebra.Order.Star.Real

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open CFSG.FeitThompson.Prep05
open ChiefFactorFaithfulImage

attribute [local instance] CFSG.FeitThompson.subgroupFintype

variable {G : Type*} [Group G]

noncomputable def conjLinear (p : ℕ) {V : Type*} [AddCommGroup V] [Module (ZMod p) V]
    {H M : Subgroup G} (hHM : M ≤ normalizer (H : Set G)) (e : ↥H ≃* Multiplicative V) :
    ↥M →* (V ≃ₗ[ZMod p] V) :=
  (mulAutMultiplicativeMulEquivLinearEquiv p V).toMonoidHom.comp
    ((MulAut.congr e).toMonoidHom.comp (conjOnNormalized H hHM))

theorem conjLinear_apply (p : ℕ) {V : Type*} [AddCommGroup V] [Module (ZMod p) V]
    {H M : Subgroup G} (hHM : M ≤ normalizer (H : Set G)) (e : ↥H ≃* Multiplicative V)
    (x : ↥M) (h : ↥H) :
    conjLinear p hHM e x (Multiplicative.toAdd (e h))
      = Multiplicative.toAdd (e (conjOnNormalized H hHM x h)) := by
  simp [conjLinear, MulAut.congr_apply]

theorem isConjModule_conjLinear (p : ℕ) {V : Type*} [AddCommGroup V] [Module (ZMod p) V]
    {H M : Subgroup G} (hHM : M ≤ normalizer (H : Set G)) (e : ↥H ≃* Multiplicative V) :
    IsConjModule p H M V e (conjLinear p hHM e) := by
  refine ⟨fun x h hc => ?_⟩
  rw [conjLinear_apply]
  change _ = e (conjOnNormalized H hHM x h)
  congr 1
  exact Subtype.ext (conjOnNormalized_apply_coe hHM x h).symm

theorem natCard_dvd_natCard_centralizerIn_sub_one [Finite G] {M U W₁ : Subgroup G}
    (hnormC : M ≤ normalizer ((centralizerIn U (hallCoreOf M) : Subgroup G) : Set G))
    (hW₁M : W₁ ≤ M) (hfree : IsFixedPointFreeOn U W₁) :
    Nat.card ↥W₁ ∣ Nat.card ↥(centralizerIn U (hallCoreOf M)) - 1 := by
  have hnorm : W₁ ≤ normalizer ((centralizerIn U (hallCoreOf M) : Subgroup G) : Set G) :=
    hW₁M.trans hnormC
  refine card_dvd_card_sub_one_of_fixedPointFree
    (φ := conjOnNormalized (centralizerIn U (hallCoreOf M)) hnorm) ?_
  intro w hw x hx
  have hwx : (w : G) * (x : G) * (w : G)⁻¹ = (x : G) := by
    have h := congrArg (Subtype.val (p := fun y => y ∈ centralizerIn U (hallCoreOf M))) hx
    rwa [conjOnNormalized_apply_coe] at h
  have hcomm : Commute (x : G) (w : G) := (mul_inv_eq_iff_eq_mul.1 hwx).symm
  have hbot := hfree (w : G) w.2 (fun h => hw (Subtype.ext h))
  have hmem : (x : G) ∈ centralizerIn U (zpowers (w : G)) := by
    refine Subgroup.mem_inf.2 ⟨centralizerIn_le _ _ x.2, Subgroup.mem_centralizer_iff.2 ?_⟩
    intro g hg
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 hg
    exact (hcomm.zpow_right n).symm
  rw [hbot, Subgroup.mem_bot] at hmem
  exact Subtype.ext hmem

noncomputable def fittingEquiv [Finite G] (M : Subgroup G) :
    ↥(fittingRaw ↥M) ≃* ↥(fittingOf M) :=
  (fittingRaw ↥M).equivMapOfInjective M.subtype M.subtype_injective

@[simp]
theorem coe_fittingEquiv [Finite G] (M : Subgroup G) (x : ↥(fittingRaw ↥M)) :
    ((fittingEquiv M x : ↥(fittingOf M)) : G) = ((x : ↥M) : G) := (rfl)

theorem fittingOf_le_hallCoreOf_of_coprime [Finite G] {M : Subgroup G}
    (h : Nat.Coprime (Nat.card ↥(fittingOf M)) ((fittingOf M).relIndex M)) :
    fittingOf M ≤ hallCoreOf M := by
  have hcard : Nat.card ↥(fittingRaw ↥M) = Nat.card ↥(fittingOf M) :=
    Nat.card_congr (fittingEquiv M).toEquiv
  have hidx : (fittingRaw ↥M).index = (fittingOf M).relIndex M := by
    rw [Subgroup.relIndex, subgroupOf_fittingOf]
  exact Subgroup.map_mono (le_hallCore_of_normal_of_isNilpotent_of_coprime
    (isGreatest_fittingRaw ↥M).1.1 (isGreatest_fittingRaw ↥M).1.2 (by rw [hcard, hidx]; exact h))

theorem indClassFun_congr_subgroup {L : Type*} [Group L] [Fintype L] {K K' : Subgroup L}
    (h : K = K') (f : ↥K → ℂ) (g : ↥K' → ℂ)
    (hfg : ∀ x : ↥K, f x = g ⟨(x : L), h ▸ x.2⟩) :
    indClassFun K f = indClassFun K' g := by
  subst h
  congr 1
  funext x
  exact (hfg x).trans (by congr 1)

theorem indBetween_fittingOf_eq [Finite G] [Fintype G] (M : Subgroup G)
    (ψ : ↥(fittingOf M) → ℂ) :
    indBetween (fittingOf M) M ψ
      = indClassFun (fittingRaw ↥M) (fun z => ψ (fittingEquiv M z)) := by
  rw [indBetween_eq_indClassFun_extendZero]
  refine indClassFun_congr_subgroup (subgroupOf_fittingOf M) _ _ ?_
  intro x
  have hx : ((x : ↥M) : G) ∈ fittingOf M := x.2
  rw [show extendZero ψ ((x : ↥M) : G) = ψ ⟨((x : ↥M) : G), hx⟩ from extendZero_coe ψ ⟨_, hx⟩]
  rfl

theorem eq_three_five_seven_of_ratio {p q u c N : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hop : Odd p) (hoq : Odd q) (hpq : p ≠ q) (hc1 : 1 < c)
    (hcp : Nat.Coprime p c) (hcq : 2 * q ∣ c - 1)
    (hN : N = (p ^ q - 1) / (p - 1)) (huN : u ≤ N)
    (hratio : (1 - 1 / ((q : ℚ) - 1) - ((q : ℚ) - 1) / (q : ℚ) ^ p
        + 1 / (((q : ℚ) - 1) * (q : ℚ) ^ p)) * (p : ℚ) ^ (q - 1) / (q : ℚ) < (u : ℚ) / (c : ℚ)) :
    q = 3 ∧ p = 5 ∧ c = 7 := by
  have hp2 : 2 ≤ p := hp.two_le
  have hq2 : 2 ≤ q := hq.two_le
  have hPR : (2 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp2
  have hQR : (2 : ℝ) ≤ (q : ℝ) := by exact_mod_cast hq2
  have hmR : kernelRatioCoeff p q * (p : ℝ) ^ (q - 1) / (q : ℝ) < (u : ℝ) / (c : ℝ) := by
    have h := (Rat.cast_lt (K := ℝ)).2 hratio
    push_cast at h
    rw [kernelRatioCoeff_eq]
    convert h using 2
  have hNR : ((N : ℝ)) = ((p : ℝ) ^ q - 1) / ((p : ℝ) - 1) := by
    have h := sub_one_mul_cast_pow_sub_one_div_sub_one hp2 q
    rw [hN, eq_div_iff (by linarith), mul_comm]
    exact h
  have huNR : (u : ℝ) ≤ (N : ℝ) := by exact_mod_cast huN
  have hcR : (0 : ℝ) < (c : ℝ) := by
    have h : (1 : ℝ) < (c : ℝ) := by exact_mod_cast hc1
    linarith
  have hqR : (0 : ℝ) < (q : ℝ) := by linarith
  have hpowR : (0 : ℝ) < (p : ℝ) ^ (q - 1) := by positivity
  have hfinal : kernelRatioCoeff p q
      < (q : ℝ) * (((p : ℝ) ^ q - 1) / ((p : ℝ) - 1)) / ((c : ℝ) * (p : ℝ) ^ (q - 1)) := by
    rw [← hNR, lt_div_iff₀ (by positivity)]
    rw [div_lt_div_iff₀ hqR hcR] at hmR
    nlinarith [hmR, huNR, hcR, hpowR, hqR]
  have hcz : (1 : ℤ) < (c : ℤ) := by exact_mod_cast hc1
  have hgcd : Int.gcd (c : ℤ) (p : ℤ) = 1 := by simpa [Nat.Coprime] using hcp.symm
  have hcqz : 2 * (q : ℤ) ∣ (c : ℤ) - 1 := by
    obtain ⟨k, hk⟩ := hcq
    refine ⟨(k : ℤ), ?_⟩
    have hcc : (c : ℤ) - 1 = ((c - 1 : ℕ) : ℤ) := by omega
    rw [hcc, hk]; push_cast; ring
  obtain ⟨h3, h5, h7⟩ := eq_three_five_seven_of_kernelRatioCoeff_lt hp hq
    (by rintro rfl; simp [Nat.odd_iff] at hop) (by rintro rfl; simp [Nat.odd_iff] at hoq)
    hpq hcz hgcd hcqz hfinal
  exact ⟨h3, h5, by exact_mod_cast h7⟩

theorem eq_one_of_odd_of_injective_pi_zmod {n a u : ℕ} (ha1 : 1 < a) (ha4 : a ∣ 4)
    (hu : Odd u) {D : Type*} [Group D] (hDu : Nat.card D = u)
    {φ : D →* (Fin n → Multiplicative (ZMod a))} (hφ : Function.Injective φ) : u = 1 := by
  have hNe : NeZero a := ⟨by omega⟩
  have hdvd : u ∣ Nat.card (Fin n → Multiplicative (ZMod a)) := by
    rw [← hDu]; exact Subgroup.card_dvd_of_injective φ hφ
  rw [show Nat.card (Fin n → Multiplicative (ZMod a)) = a ^ n by
    simp [Nat.card_eq_fintype_card]] at hdvd
  have h2 : a ∣ 2 ^ 2 := by simpa using ha4
  have hdvd2 : u ∣ 2 ^ (2 * n) := hdvd.trans (by
    calc a ^ n ∣ (2 ^ 2) ^ n := pow_dvd_pow_of_dvd h2 n
      _ = 2 ^ (2 * n) := by rw [← pow_mul])
  exact Nat.Coprime.eq_one_of_dvd ((Nat.coprime_two_right.mpr hu).pow_right _) hdvd2

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

attribute [local instance] CFSG.FeitThompson.subgroupFintype

universe u

theorem FNI_type_p_inner_action_faithful
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FNI_type_p_inner_action_faithful.{u} := by
  intro G _ _ hG M U W₁ W₂ hM hc
  let _ : Fintype G := Fintype.ofFinite G
  obtain ⟨-, hpp, hqp, hop, hoq, hpq, -, -, hsemi₁, hsemi₂, hcop, hfree,
    hVex, hcardH, -, -, -, -, hCltU, hnormC, hFdir, -, -, -⟩ :=
    h₂ G hG M U W₁ W₂ hM hc (Nat.card ↥W₂) (Nat.card ↥W₁) rfl rfl
  set C : Subgroup G := centralizerIn U (hallCoreOf M) with hCdef
  set p : ℕ := Nat.card ↥W₂ with hpdef
  set q : ℕ := Nat.card ↥W₁ with hqdef
  set c : ℕ := Nat.card ↥C with hcdef
  set uu : ℕ := C.relIndex U with huudef
  have hCbot : C = ⊥ := by
    by_contra hCne
    have hc1 : 1 < c := (Subgroup.one_lt_card_iff_ne_bot C).2 hCne
    have huu2 : 2 ≤ uu := by
      have h1 : uu ≠ 1 := fun h =>
        hCltU.ne (le_antisymm hCltU.le (Subgroup.relIndex_eq_one.1 h))
      have h0 : uu ≠ 0 := by
        rw [huudef, Subgroup.relIndex]
        exact Subgroup.index_ne_zero_of_finite
      omega
    have hqc : q ∣ c - 1 :=
      natCard_dvd_natCard_centralizerIn_sub_one hnormC hc.le_M_W₁ hfree
    have hcodd : Odd c := Odd.of_dvd_nat hG.odd_natCard C.card_subgroup_dvd_card
    have h2qc : 2 * q ∣ c - 1 := by
      have h2 : 2 ∣ c - 1 := by
        obtain ⟨k, hk⟩ := hcodd
        omega
      exact Nat.Coprime.mul_dvd_of_dvd_of_dvd
        (Nat.coprime_two_left.mpr hoq) h2 hqc
    have hpc : Nat.Coprime p c := by
      have hpH : p ∣ Nat.card ↥(hallCoreOf M) := by
        rw [hcardH]; exact dvd_pow_self _ hqp.pos.ne'
      have hcU : c ∣ Nat.card ↥U := Subgroup.card_dvd_of_le (centralizerIn_le _ _)
      exact Nat.Coprime.coprime_dvd_right (hcU.trans (Dvd.intro _ rfl))
        (Nat.Coprime.coprime_dvd_left hpH hcop)
    obtain ⟨V, _, _, -, ⟨e⟩⟩ := hVex
    have hHM : M ≤ normalizer ((hallCoreOf M : Subgroup G) : Set G) :=
      le_normalizer_map_subtype_hallCore M
    obtain ⟨-, -, hDcard, hDodd, -, -, -, -, -, hxor, huuN⟩ :=
      FNI_type_p_core_linear_alternative.{u, u} h₂ G hG M U W₁ W₂ hM hc p q uu
        ((p ^ q - 1) / (p - 1)) rfl rfl rfl rfl V e
        (conjLinear p hHM e) (isConjModule_conjLinear _ hHM e) _ _ rfl rfl
    have hA : CFSG.FeitThompson.Prep03.IsAmbient G :=
      ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
    obtain ⟨ψ, hψIrr, hψ1, β, -, -, lam, -, hlam, hlamIrr, -, -, hker⟩ :=
      FNI_type_p_fitting_induced_witness.{u} h₂ G hG M U W₁ W₂ hM hc q uu rfl rfl hCne
    have hratio := h₁ G hA M U W₁ W₂ ⟨hA, hM, hc⟩ p q uu c rfl rfl rfl rfl
      (1 - 1 / ((q : ℚ) - 1) - ((q : ℚ) - 1) / (q : ℚ) ^ p
        + 1 / (((q : ℚ) - 1) * (q : ℚ) ^ p)) rfl
      ⟨fun z => ψ (fittingEquiv M z),
        FrobeniusInduction.mem_Irr_comp_mulEquiv hψIrr (fittingEquiv M), by simpa using hψ1,
        by rw [← indBetween_fittingOf_eq, ← hlam]; exact hlamIrr,
        by rw [← indBetween_fittingOf_eq, ← hlam]; exact hker⟩
    obtain ⟨hq3, hp5, hc7⟩ :=
      eq_three_five_seven_of_ratio hpp hqp hop hoq hpq hc1 hpc h2qc rfl huuN hratio
    have huuN31 : uu ∣ 31 := by
      rcases hxor with ⟨⟨-, L, -, -, -, -, -, ⟨a, ha1, ha4, φ, hφ⟩, -⟩, -⟩ |
        ⟨⟨-, E, -, -, -, ρ, -, -, -, -, -, hdvd⟩, -⟩
      · exfalso
        have ha4' : a ∣ 4 := by rw [hp5] at ha4; simpa using ha4
        have := eq_one_of_odd_of_injective_pi_zmod ha1 ha4' hDodd hDcard hφ
        omega
      · have hN : (p ^ q - 1) / (p - 1) = 31 := by rw [hp5, hq3]; norm_num
        rwa [hN] at hdvd
    have hFcard : Nat.card ↥(fittingOf M) = 875 := by
      rw [hFdir.card_eq_mul, ← hcdef, hcardH, hp5, hq3, hc7]; norm_num
    have hidx : (fittingOf M).relIndex M = q * uu :=
      relIndex_fittingOf_eq hsemi₁ hsemi₂ hFdir
    have hidxdvd : (fittingOf M).relIndex M ∣ 93 := by
      rw [hidx, hq3]
      exact mul_dvd_mul_left 3 huuN31 |>.trans (by norm_num)
    have hFH : fittingOf M ≤ hallCoreOf M := by
      refine fittingOf_le_hallCoreOf_of_coprime ?_
      rw [hFcard]
      exact Nat.Coprime.coprime_dvd_right hidxdvd (by norm_num)
    have hCH : C ≤ hallCoreOf M := hFdir.right_le.trans hFH
    have h7 : (7 : ℕ) ∣ 125 := by
      have h := Subgroup.card_dvd_of_le hCH
      rwa [← hcdef, hc7, hcardH, hp5, hq3, show (5 : ℕ) ^ 3 = 125 from by norm_num] at h
    norm_num at h7
  exact ⟨hCbot, by rw [← hFdir.sup_eq, hCbot, sup_bot_eq]⟩

end

end CFSG.FeitThompson.Proofs
