/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PairedSupportingCrossedAlternatives.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.TypePFieldInnerComplementOrder
import CFSG.FeitThompson.Local.TypePInnerActionFaithful
import CFSG.FeitThompson.Local.TypePReducibleInnerActionOrder
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SmallSideNormBoundException
import CFSG.FeitThompson.Representations.ActualTypeICrossedControl
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.ExponentialBounds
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
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Norm.Defs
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
public import Mathlib.Tactic.IntervalCases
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem relIndex_hallCoreIn_eq_hallCoreIndex [Finite G] (X : Subgroup G) :
    (_root_.CFSG.FeitThompson.hallCoreIn X).relIndex X = CFSG.FeitThompson.hallCoreIndex X := by
  rw [CFSG.FeitThompson.hallCoreIndex_eq]

theorem indClassFun_principal_eq_indBetween [Finite G] (X : Subgroup G) (inst : Fintype ↥X) :
    @indClassFun ↥X _ (hallCore ↥X) inst (principalClassFun ↥(hallCore ↥X))
      = CFSG.FeitThompson.indBetween (CFSG.FeitThompson.hallCoreIn X) X 1 := by
  refine Eq.symm ((_root_.CFSG.FeitThompson.Proofs.CrossedTypeI.indBetween_hallCoreIn_eq_indClassFun X
    (1 : ↥(_root_.CFSG.FeitThompson.hallCoreIn X) → ℂ)).trans ?_)
  rw [coe_principalClassFun]
  rfl

variable [Fintype G]

theorem coreTau_eq_tauDade (X : Subgroup G) (f : ↥X → ℂ) :
    _root_.CFSG.FeitThompson.coreTau X f = CFSG.FeitThompson.tauDade X f := by
  rw [_root_.CFSG.FeitThompson.coreTau_eq, hallCoreSharp_eq]
  rfl

theorem indFamNonprincipal_eq_calLFam (X : Subgroup G) :
    _root_.CFSG.FeitThompson.indFamNonprincipal X = CFSG.FeitThompson.calLFam X := by
  classical
  rw [_root_.CFSG.FeitThompson.Proofs.CrossedTypeI.calLFam_eq_indFam X,
    _root_.CFSG.FeitThompson.indFamNonprincipal, coe_principalClassFun]

namespace CoreCharData

variable {X : Subgroup G} {ν : (↥X → ℂ) → (G → ℂ)} {φ : ↥X → ℂ} {β : G → ℂ}

theorem isCoherentDade (h : _root_.CFSG.FeitThompson.IsCoreCharData X ν φ β) :
    CFSG.FeitThompson.IsCoherentDade X ν := by
  have hset := indFamNonprincipal_eq_calLFam X
  refine ⟨fun f hf g hg => h.map_add f g (by rwa [hset]) (by rwa [hset]),
    fun f hf => h.mem_virtualChars f (by rwa [hset]), fun f hf g hg => ?_,
    fun f hf hf1 => by rw [h.eq_coreTau f (by rwa [hset]) hf1, coreTau_eq_tauDade]⟩
  have key := h.inner_eq f g (by rwa [hset]) (by rwa [hset])
  have _ : Fintype ↥X := Fintype.ofFinite _
  rw [CFSG.FeitThompson.cfInnerFin_eq_cfInner, CFSG.FeitThompson.cfInnerFin_eq_cfInner]
  refine key.trans ?_
  congr 1
  exact Subsingleton.elim _ _

theorem mem_calLFam (h : _root_.CFSG.FeitThompson.IsCoreCharData X ν φ β) :
    φ ∈ CFSG.FeitThompson.calLFam X := by
  rw [← indFamNonprincipal_eq_calLFam X]; exact h.mem_φ

theorem apply_one (h : _root_.CFSG.FeitThompson.IsCoreCharData X ν φ β) :
    φ 1 = ((CFSG.FeitThompson.hallCoreIndex X : ℕ) : ℂ) := by
  rw [h.φ_apply_one, CFSG.FeitThompson.hallCoreIndex_eq,
    _root_.CFSG.FeitThompson.Proofs.CrossedTypeI.index_hallCore_eq_relIndex]

theorem beta_eq (h : _root_.CFSG.FeitThompson.IsCoreCharData X ν φ β) :
    β = CFSG.FeitThompson.tauDade X (CFSG.FeitThompson.indBetween (CFSG.FeitThompson.hallCoreIn X) X 1 - φ) := by
  rw [h.β_eq, coreTau_eq_tauDade, indClassFun_principal_eq_indBetween X]

end CoreCharData

theorem sub_one_le_mul_of_div_le {v k : ℕ} (hk : 0 < k) (h1 : 1 ≤ v)
    (h : ((v : ℚ) - 1) / (k : ℚ) ≤ (k : ℚ) - 1) : v - 1 ≤ k * (k - 1) := by
  have hk0 : (0 : ℚ) < (k : ℚ) := by exact_mod_cast hk
  have h' : ((v : ℚ) - 1) ≤ ((k : ℚ) - 1) * (k : ℚ) := (div_le_iff₀ hk0).1 h
  have hcast : ((v - 1 : ℕ) : ℚ) ≤ ((k * (k - 1) : ℕ) : ℚ) := by
    push_cast [Nat.cast_sub h1, Nat.cast_sub hk]
    linarith
  exact_mod_cast hcast

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.Prep05

universe u

theorem natCard_reciprocal_complement (h₂ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₄ : Statements.FNI_type_p_elementary_core_structure.{u})
    {G : Type u} [Group G] [Finite G] (hG : IsMinimalSimpleOdd G)
    (T V W₁ W₂ : Subgroup G) (hT : IsCoatom T)
    (hcT : IsWitnessedPConfiguration T V W₂ W₁)
    (hqp : Nat.card ↥W₁ < Nat.card ↥W₂) :
    Nat.card ↥V = (Nat.card ↥W₁ ^ Nat.card ↥W₂ - 1) / (Nat.card ↥W₁ - 1) := by
  set q := Nat.card ↥W₁ with hq
  set p := Nat.card ↥W₂ with hp
  obtain ⟨-, hqq, hpp, hoq, hop, hqpne, -, -, -, -, -, -, hmod, hcard, -⟩ :=
    h₄ G hG T V W₂ W₁ hT hcT q p rfl rfl
  have hq3 : 3 ≤ q := hqq.odd_iff.mp hoq
  obtain ⟨Vt, hVadd, hVmod, hdim, ⟨e⟩⟩ := hmod
  have hTnorm : T ≤ normalizer ((hallCoreOf T : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore T
  have hρ := isConjModule_conjLinear q hTnorm e
  have hirr : IsIrreducibleLinear ((V.subgroupOf T).map (conjLinear q hTnorm e)) := by
    by_contra hcon
    rw [IsIrreducibleLinear] at hcon
    push Not at hcon
    obtain ⟨W, hWinv, hWne⟩ := hcon
    obtain ⟨hp3, -⟩ := FNI_type_p_reducible_inner_action_order.{u, u} h₂ h₄ G hG T V W₂ W₁ hT hcT
      q p rfl rfl Vt e (conjLinear q hTnorm e) hρ ⟨W, hWne.1, hWne.2, hWinv⟩
    omega
  obtain ⟨-, -, hfull⟩ := FNI_type_p_field_inner_complement_order.{u, u} h₂ h₄ G hG T V W₂ W₁ hT hcT
    q p ((q ^ p - 1) / (q - 1)) rfl rfl rfl Vt e (conjLinear q hTnorm e) hρ hirr
  exact hfull (fun hdvd => absurd (Nat.le_of_dvd (by omega) hdvd) (by omega))

theorem FNI_paired_supporting_crossed_alternatives
    (h₁ : Statements.FCH_actual_type_I_crossed_control.{u})
    (h₂ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₃ : Statements.FNI_paired_supporting_maxima_nonconjugate.{u})
    (h₄ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FNI_paired_supporting_crossed_alternatives.{u} := by
  intro G _ _ hG S T L U V W₁ W₂ y hsetup hIL heL M hM hIM hHM heM νL φL βL hLdata νM φM βM hMdata
  have hG2 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG5 : IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  set p := Nat.card ↥W₂ with hp
  set q := Nat.card ↥W₁ with hq
  obtain ⟨-, hpp, hqq, hop, hoq, hpq, -⟩ :=
    h₄ G hG5 S U W₁ W₂ hsetup.isCoatom_S hsetup.config_S p q rfl rfl
  have hqp : q < p := hsetup.natCard_lt
  have hnc : ∀ g : G, L ≠ CFSG.FeitThompson.conjSubgroup M g := by
    intro g
    exact h₃ G hG S T L U V W₁ W₂ y hsetup M hM hHM g
  have heL' : CFSG.FeitThompson.hallCoreIndex L = p * q := by
    rw [← relIndex_hallCoreIn_eq_hallCoreIndex]; exact heL
  have heM' : CFSG.FeitThompson.hallCoreIndex M = p * q := by
    rw [← relIndex_hallCoreIn_eq_hallCoreIndex]; exact heM
  obtain ⟨-, -, hor, hbd₁₂, hbd₂₁⟩ :=
    h₁ G hG2 M L hM hsetup.isCoatom_L hnc hIM hIL
      (Nat.card ↥(CFSG.FeitThompson.hallCoreIn M))
      (Nat.card ↥(CFSG.FeitThompson.hallCoreIn L))
      (CFSG.FeitThompson.hallCoreIndex M)
      (CFSG.FeitThompson.hallCoreIndex L) rfl rfl rfl rfl
      νM (CoreCharData.isCoherentDade hMdata) νL (CoreCharData.isCoherentDade hLdata)
      φM (CoreCharData.mem_calLFam hMdata) (CoreCharData.apply_one hMdata)
      φL (CoreCharData.mem_calLFam hLdata) (CoreCharData.apply_one hLdata)
      βM βL (CoreCharData.beta_eq hMdata) (CoreCharData.beta_eq hLdata)
      _ _ rfl rfl
  rw [CFSG.FeitThompson.cfInnerFin_eq_cfInner,
    CFSG.FeitThompson.cfInnerFin_eq_cfInner] at hor
  rw [CFSG.FeitThompson.cfInnerFin_eq_cfInner] at hbd₁₂
  rw [CFSG.FeitThompson.cfInnerFin_eq_cfInner] at hbd₂₁
  rcases hor with hc | hc
  ·
    refine Or.inl ⟨hc, ?_⟩
    have hbd := hbd₁₂ hc
    rw [heL', heM'] at hbd
    push_cast at hbd
    exact hbd
  ·
    refine Or.inr ⟨hc, ?_⟩
    have hbd := hbd₂₁ hc
    rw [heL', heM'] at hbd
    have hHMV : CFSG.FeitThompson.hallCoreIn M = V := hHM
    rw [hHMV] at hbd
    have hv := natCard_reciprocal_complement h₂ h₄ hG5 T V W₁ W₂ hsetup.isCoatom_T
      hsetup.config_T hqp
    have hk : 0 < p * q := Nat.mul_pos hpp.pos hqq.pos
    have h1 : 1 ≤ Nat.card ↥V := Nat.card_pos
    have hnat := sub_one_le_mul_of_div_le hk h1 hbd
    rw [hv] at hnat
    exact eq_three_and_eq_five_of_sub_one_le_mul hpp hqq hop hoq hqp hnat

end

end CFSG.FeitThompson.Proofs
