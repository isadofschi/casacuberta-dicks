/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PairedFullSupportForcesFieldAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BlackburnCoprimeCentralProduct
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.FreePrimeActionCentralizerBound
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.LocalTypeIAlternative
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonuniquePlaneLineCentralizerBounds
import CFSG.FeitThompson.Local.PCoreLinearAlternativePConfiguration
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TypePInnerActionFaithful
import CFSG.FeitThompson.Local.TypePReducibleInnerActionOrder
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PTypeClausesIndependentOfComplement
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.TypeISupportingGroupConfiguration
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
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
public import Mathlib.Data.Nat.GCD.BigOperators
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

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open CFSG.FeitThompson.Prep05

universe u

namespace PairedFullSupportFieldAction

section Submodule

variable {G : Type*} [Group G] {H : Subgroup G} {Vm : Type*} [AddCommGroup Vm]

def submoduleOfSubgroup (p : ℕ) [Module (ZMod p) Vm] (e : ↥H ≃* Multiplicative Vm)
    (K : Subgroup G) : Submodule (ZMod p) Vm :=
  AddSubgroup.toZModSubmodule p
    (Subgroup.toAddSubgroup' ((K.subgroupOf H).map e.toMonoidHom))

variable {p : ℕ} [Module (ZMod p) Vm] {e : ↥H ≃* Multiplicative Vm} {K : Subgroup G}

theorem mem_submoduleOfSubgroup {v : Vm} :
    v ∈ submoduleOfSubgroup p e K ↔ ((e.symm (Multiplicative.ofAdd v) : ↥H) : G) ∈ K := by
  have hiff : v ∈ submoduleOfSubgroup p e K ↔
      Multiplicative.ofAdd v ∈ (K.subgroupOf H).map e.toMonoidHom := Iff.rfl
  rw [hiff, Subgroup.mem_map]
  refine ⟨?_, fun h => ⟨e.symm (Multiplicative.ofAdd v), (Subgroup.mem_subgroupOf).2 h,
    e.apply_symm_apply _⟩⟩
  rintro ⟨x, hx, hxv⟩
  have h : e.symm (Multiplicative.ofAdd v) = x := by
    rw [← hxv]; exact e.symm_apply_apply x
  rw [h]
  exact (Subgroup.mem_subgroupOf).1 hx

theorem mem_submoduleOfSubgroup_toAdd {x : ↥H} :
    Multiplicative.toAdd (e x) ∈ submoduleOfSubgroup p e K ↔ (x : G) ∈ K := by
  rw [mem_submoduleOfSubgroup,
    show Multiplicative.ofAdd (Multiplicative.toAdd (e x)) = e x from rfl,
    MulEquiv.symm_apply_apply]

theorem submoduleOfSubgroup_eq_bot_iff (hKH : K ≤ H) :
    submoduleOfSubgroup p e K = ⊥ ↔ K = ⊥ := by
  constructor
  · intro h
    refine le_antisymm (fun x hx => ?_) bot_le
    have hxH : x ∈ H := hKH hx
    have hmem : Multiplicative.toAdd (e ⟨x, hxH⟩) ∈ submoduleOfSubgroup p e K :=
      mem_submoduleOfSubgroup_toAdd.2 hx
    rw [h, Submodule.mem_bot] at hmem
    have h2 : (⟨x, hxH⟩ : ↥H) = 1 := by
      refine e.injective ?_
      rw [map_one]
      exact Multiplicative.toAdd.injective (by simpa using hmem)
    exact Subgroup.mem_bot.2 (congrArg Subtype.val h2)
  · rintro rfl
    refine le_antisymm (fun v hv => ?_) bot_le
    have h := mem_submoduleOfSubgroup.1 hv
    rw [Subgroup.mem_bot] at h
    have h3 := congrArg e (Subtype.ext h : e.symm (Multiplicative.ofAdd v) = 1)
    rw [MulEquiv.apply_symm_apply, map_one] at h3
    exact (Submodule.mem_bot _).2 (Multiplicative.ofAdd.injective h3)

theorem submoduleOfSubgroup_eq_top_iff :
    submoduleOfSubgroup p e K = ⊤ ↔ H ≤ K := by
  refine ⟨fun h x hx => ?_, fun h => le_antisymm le_top fun v _ =>
    mem_submoduleOfSubgroup.2 (h (e.symm (Multiplicative.ofAdd v)).2)⟩
  have hmem : Multiplicative.toAdd (e ⟨x, hx⟩) ∈ submoduleOfSubgroup p e K := by
    rw [h]; exact Submodule.mem_top
  exact mem_submoduleOfSubgroup_toAdd.1 hmem

theorem isInvariantSubmodule_submoduleOfSubgroup {M U : Subgroup G}
    {ρ : ↥M →* (Vm ≃ₗ[ZMod p] Vm)} (hρ : IsConjModule p H M Vm e ρ)
    (hHM : M ≤ normalizer (H : Set G))
    (hinv : ∀ x ∈ U, ∀ z ∈ K, x * z * x⁻¹ ∈ K) :
    IsInvariantSubmodule ((U.subgroupOf M).map ρ) (submoduleOfSubgroup p e K) := by
  rintro g hg v hv
  obtain ⟨x, hx, rfl⟩ := Subgroup.mem_map.1 hg
  have hxU : (x : G) ∈ U := (Subgroup.mem_subgroupOf).1 hx
  set z : ↥H := e.symm (Multiplicative.ofAdd v) with hz
  have hzK : (z : G) ∈ K := mem_submoduleOfSubgroup.1 hv
  have hvz : v = Multiplicative.toAdd (e z) := by rw [hz]; simp
  rw [hvz, CFSG.FeitThompson.Proofs.toAdd_e_conj hρ hHM x z]
  exact mem_submoduleOfSubgroup_toAdd.2 (hinv (x : G) hxU (z : G) hzK)

end Submodule

section Ambient

variable {G : Type u} [Group G]

theorem hallCoreIn_eq_hallCoreOf (M : Subgroup G) :
    CFSG.FeitThompson.hallCoreIn M = CFSG.FeitThompson.Prep05.hallCoreOf M := (rfl)

variable [Finite G]

theorem isMinimalSimpleOdd_of_isOddSimpleMinimal (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) :
    CFSG.FeitThompson.Prep05.IsMinimalSimpleOdd G :=
  ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩

theorem isAmbient_of_isOddSimpleMinimal [Fintype G] (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) :
    CFSG.FeitThompson.Prep03.IsAmbient G :=
  ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩

theorem isMinimalSimpleOddOrder_of_isOddSimpleMinimal (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) :
    CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
  ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩

end Ambient

section Clauses

variable {G : Type u} [Group G] [Finite G]

theorem natCard_hallCoreIn_of_elementary_core_structure
    (h₂ : CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {M U W₁ W₂ : Subgroup G} (hM : IsCoatom M)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    Nat.card ↥(CFSG.FeitThompson.hallCoreIn M) = Nat.card ↥W₂ ^ Nat.card ↥W₁ := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, hcard, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₂ G (isMinimalSimpleOdd_of_isOddSimpleMinimal hG) M U W₁ W₂ hM hc _ _ rfl rfl
  rw [hallCoreIn_eq_hallCoreOf]
  exact hcard

theorem eq_bot_or_eq_hallCoreIn_of_le_normalizer
    (h₂ : CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {M U W₁ W₂ : Subgroup G} (hM : IsCoatom M)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) {N : Subgroup G}
    (hN : N ≤ CFSG.FeitThompson.hallCoreIn M) (hnorm : M ≤ normalizer (N : Set G)) :
    N = ⊥ ∨ N = CFSG.FeitThompson.hallCoreIn M := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, hmin, -, -, -, -, -, -⟩ :=
    h₂ G (isMinimalSimpleOdd_of_isOddSimpleMinimal hG) M U W₁ W₂ hM hc _ _ rfl rfl
  exact hmin N hN hnorm

theorem eq_three_of_forall_conj_mem
    (h₁ : CFSG.FeitThompson.Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {M U W₁ W₂ : Subgroup G} (hM : IsCoatom M)
    (hc : IsWitnessedPConfiguration M U W₁ W₂) {K : Subgroup G}
    (hKH : K ≤ CFSG.FeitThompson.hallCoreIn M) (hKbot : K ≠ ⊥) (hKtop : K ≠ CFSG.FeitThompson.hallCoreIn M)
    (hinv : ∀ x ∈ U, ∀ z ∈ K, x * z * x⁻¹ ∈ K) :
    Nat.card ↥W₁ = 3 ∧ Nat.card ↥U = ((Nat.card ↥W₂ - 1) / 2) ^ 2 ∧
      Odd ((Nat.card ↥W₂ - 1) / 2) ∧ 1 < (Nat.card ↥W₂ - 1) / 2 := by
  set p : ℕ := Nat.card ↥W₂ with hpdef
  set q : ℕ := Nat.card ↥W₁ with hqdef
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -,
    ⟨Vm, _, _, -, ⟨e⟩⟩, -, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₂ G (isMinimalSimpleOdd_of_isOddSimpleMinimal hG) M U W₁ W₂ hM hc p q rfl rfl
  have hHM : M ≤ normalizer ((CFSG.FeitThompson.Prep05.hallCoreOf M : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore M
  set ρ : ↥M →* (Vm ≃ₗ[ZMod p] Vm) := conjLinear p hHM e with hρdef
  have hρ : IsConjModule p (CFSG.FeitThompson.Prep05.hallCoreOf M) M Vm e ρ :=
    isConjModule_conjLinear p hHM e
  have hKH' : K ≤ CFSG.FeitThompson.Prep05.hallCoreOf M := hKH
  have hred : ∃ W : Submodule (ZMod p) Vm, W ≠ ⊥ ∧ W ≠ ⊤ ∧
      IsInvariantSubmodule ((U.subgroupOf M).map ρ) W :=
    ⟨submoduleOfSubgroup p e K,
      fun h => hKbot ((submoduleOfSubgroup_eq_bot_iff hKH').1 h),
      fun h => hKtop (le_antisymm hKH (submoduleOfSubgroup_eq_top_iff.1 h)),
      isInvariantSubmodule_submoduleOfSubgroup hρ hHM hinv⟩
  obtain ⟨hq3, hrest⟩ :=
    CFSG.FeitThompson.Proofs.FNI_type_p_reducible_inner_action_order.{u, u} h₁ h₂ G
      (isMinimalSimpleOdd_of_isOddSimpleMinimal hG) M U W₁ W₂ hM hc p q rfl rfl Vm e ρ hρ hred
  obtain ⟨hUcard, -, -, hAodd, hA1⟩ := hrest ((p - 1) / 2) rfl
  exact ⟨hq3, hUcard, hAodd, hA1⟩

end Clauses

section Core

variable {G : Type u} [Group G] [Finite G]

theorem not_sq_dvd_cube_sub_one {A : ℕ} (hodd : Odd A) (hA1 : 1 < A) (h3 : ¬ (3 ∣ A)) :
    ¬ A ^ 2 ∣ (2 * A + 1) ^ 3 - 1 := by
  intro hdvd
  have hexp : (2 * A + 1) ^ 3 - 1 = A ^ 2 * (8 * A + 12) + 6 * A := by ring_nf; omega
  rw [hexp] at hdvd
  have h6A : A ^ 2 ∣ 6 * A := (Nat.dvd_add_right (Dvd.intro _ rfl)).mp hdvd
  have hA0 : 0 < A := by omega
  have hA6 : A ∣ 6 := by
    obtain ⟨c, hc⟩ := h6A
    exact ⟨c, Nat.eq_of_mul_eq_mul_left hA0 (by rw [mul_comm A 6, hc]; ring)⟩
  have hle : A ≤ 6 := Nat.le_of_dvd (by norm_num) hA6
  rw [Nat.odd_iff] at hodd
  interval_cases A <;> revert hodd h3 h6A <;> decide

theorem not_dvd_sub_one_and_self {r n : ℕ} (hr : 1 < r) (h1 : r ∣ n - 1) (hrn : r ∣ n)
    (hn : 1 < n) : False := by
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := hrn
  have hb' : r * (b - a) = 1 := by rw [Nat.mul_sub]; omega
  have := Nat.eq_one_of_mul_eq_one_right hb'
  omega

theorem exists_isSylow_mem_of_orderOf_eq {U : Subgroup G} {r : ℕ} (hr : r.Prime) {x : G}
    (hxU : x ∈ U) (hxord : orderOf x = r) :
    ∃ R0 : Subgroup G, R0 ≤ U ∧ x ∈ R0 ∧
      Nat.card ↥R0 = r ^ (Nat.card ↥U).factorization r := by
  have := Fact.mk hr
  set x' : ↥U := ⟨x, hxU⟩ with hx'
  have hzp : IsPGroup r ↥(zpowers x') := by
    refine IsPGroup.of_card (n := 1) ?_
    rw [Nat.card_zpowers, pow_one, hx', ← hxord]
    exact (orderOf_coe (⟨x, hxU⟩ : ↥U)).symm
  obtain ⟨P, hP⟩ := hzp.exists_le_sylow
  exact ⟨(P : Subgroup ↥U).map U.subtype, Subgroup.map_subtype_le _,
    Subgroup.mem_map.2 ⟨x', hP (mem_zpowers x'), rfl⟩,
    by rw [Subgroup.card_map_of_injective U.subtype_injective]; exact P.card_eq_multiplicity⟩

theorem ne_L_of_isPairedSupportingSetup
    (h₂ : CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {S T L U V W₁ W₂ : Subgroup G} {y : G}
    (hsetup : CFSG.FeitThompson.IsPairedSupportingSetup S T L U V W₁ W₂ y) : S ≠ L := by
  obtain ⟨-, -, -, -, -, -, hUne, -, -, -, hcop, -, -, -, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₂ G (isMinimalSimpleOdd_of_isOddSimpleMinimal hG) S U W₁ W₂ hsetup.isCoatom_S
      hsetup.config_S _ _ rfl rfl
  intro hSL
  have hUH : U ≤ hallCoreOf S := by
    rw [show hallCoreOf S = _root_.CFSG.FeitThompson.hallCoreIn L by
      rw [← hSL, hallCoreIn_eq_hallCoreOf]]
    exact hsetup.le_hallCoreIn_L
  exact hUne (Subgroup.card_eq_one.1
    (Nat.eq_one_of_dvd_coprimes
      (Nat.Coprime.coprime_dvd_left (Subgroup.card_dvd_of_le hUH) hcop)
      dvd_rfl (Dvd.intro _ rfl)))

theorem centralizer_le_of_mem_coreFixedSet
    (h₃ : CFSG.FeitThompson.Statements.FTS_type_II_extended_support_ti.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {S T L U V W₁ W₂ : Subgroup G} {y : G}
    (hsetup : CFSG.FeitThompson.IsPairedSupportingSetup S T L U V W₁ W₂ y)
    {x : G} (hxS' : x ∈ (⁅S, S⁆ : Subgroup G)) (hx1 : x ≠ 1)
    (hxc : CFSG.FeitThompson.Prep09.centIn (CFSG.FeitThompson.Prep09.hallCoreIn S) {x} ≠ ⊥) :
    centralizer ({x} : Set G) ≤ S := by
  obtain ⟨-, -, -, -, -, -, hcent⟩ :=
    h₃ G (isMinimalSimpleOddOrder_of_isOddSimpleMinimal hG) S U W₁ W₂ hsetup.isCoatom_S
      hsetup.isTypeII_S
      (hsetup.isTypeII_S.clauses_of_isWitnessedPConfiguration
        (hG.isSolvable_of_ne_top S hsetup.isCoatom_S.1) hsetup.config_S) _ rfl
  rw [hcent x (Or.inl ⟨hxS', hx1, hxc⟩)]
  exact inf_le_left

theorem natCard_W₁_ne_three_of_isPairedSupportingSetup
    (h₂ : CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (h₃ : CFSG.FeitThompson.Statements.FTS_type_II_extended_support_ti.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {S T L U V W₁ W₂ : Subgroup G} {y : G}
    (hsetup : CFSG.FeitThompson.IsPairedSupportingSetup S T L U V W₁ W₂ y)
    (hq3 : Nat.card ↥W₁ = 3)
    (hUcard : Nat.card ↥U = ((Nat.card ↥W₂ - 1) / 2) ^ 2)
    (hAodd : Odd ((Nat.card ↥W₂ - 1) / 2)) (hA1 : 1 < (Nat.card ↥W₂ - 1) / 2) :
    False := by
  set p : ℕ := Nat.card ↥W₂ with hpdef
  set A : ℕ := (p - 1) / 2 with hAdef
  obtain ⟨-, hpp, -, hop, -, -, hUne, hUcomm, hsemiS, hsemiUW, hcop, hfpf,
    -, hHcard, -, -, -, -, -, -, -, -, -, -⟩ :=
    h₂ G (isMinimalSimpleOdd_of_isOddSimpleMinimal hG) S U W₁ W₂ hsetup.isCoatom_S
      hsetup.config_S p (Nat.card ↥W₁) rfl rfl
  have hp2A : p = 2 * A + 1 := by obtain ⟨k, hk⟩ := hop; rw [hAdef]; omega
  have hU1 : 1 < Nat.card ↥U := (Subgroup.one_lt_card_iff_ne_bot U).2 hUne
  have hUS : U ≤ S := hsetup.config_S.le_M_E
  have hSN : S ≤ normalizer ((hallCoreOf S : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore S
  have hdvdW : Nat.card ↥W₁ ∣ Nat.card ↥U - 1 :=
    natCard_dvd_sub_one_of_forall_inf_centralizer_eq_bot (le_refl U)
      hsemiUW.right_le_normalizer
      fun w hw hw1 => inf_centralizer_singleton_eq_bot_of_isFixedPointFreeOn hfpf hw hw1
  have h3A : ¬ (3 ∣ A) := by
    intro h3
    have h9 : 3 ∣ A ^ 2 := Dvd.dvd.pow h3 (by norm_num)
    have hA2 : 1 ≤ A ^ 2 := Nat.one_le_pow _ _ (by omega)
    rw [hq3, hUcard] at hdvdW
    omega
  by_cases hfreeU : ∀ u ∈ U, u ≠ 1 → hallCoreOf S ⊓ centralizer ({u} : Set G) = ⊥
  ·
    have hdvd : Nat.card ↥U ∣ Nat.card ↥(hallCoreOf S) - 1 :=
      natCard_dvd_sub_one_of_forall_inf_centralizer_eq_bot (le_refl _) (hUS.trans hSN) hfreeU
    rw [hHcard, hq3, hUcard, hp2A] at hdvd
    exact not_sq_dvd_cube_sub_one hAodd hA1 h3A hdvd
  ·
    push Not at hfreeU
    obtain ⟨u, huU, hu1, hunb⟩ := hfreeU
    have hord : orderOf u ≠ 1 := by simpa [orderOf_eq_one_iff] using hu1
    obtain ⟨r, hr, k, hk⟩ := Nat.exists_prime_and_dvd hord
    have hu0 : 0 < orderOf u := orderOf_pos u
    have hk0 : k ≠ 0 := by rintro rfl; rw [Nat.mul_zero] at hk; omega
    set x : G := u ^ k with hxdef
    have hxord : orderOf x = r := by
      rw [hxdef, orderOf_pow_of_dvd hk0 ⟨r, by rw [hk]; ring⟩, hk,
        Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hk0)]
    have hxU : x ∈ U := U.pow_mem huU k
    have hx1 : x ≠ 1 := fun h => by rw [h, orderOf_one] at hxord; exact hr.one_lt.ne hxord
    have hxnb : hallCoreOf S ⊓ centralizer ({x} : Set G) ≠ ⊥ := fun hb =>
      hunb (le_antisymm (le_trans (inf_le_inf_left _ fun z hz => by
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hz ⊢
        rw [hxdef]
        exact (Commute.pow_left (h := hz.symm) k).symm) (le_of_eq hb)) bot_le)
    have hxS : centralizer ({x} : Set G) ≤ S :=
      centralizer_le_of_mem_coreFixedSet h₃ hG hsetup
        (hsetup.config_S.le_commutator_E hxU) hx1 hxnb
    have hrU : r ∣ Nat.card ↥U := hxord ▸ Subgroup.orderOf_dvd_natCard U hxU
    have hrleA : r ≤ A := Nat.le_of_dvd (by omega) (hr.dvd_of_dvd_pow (hUcard ▸ hrU))
    have hrH : ¬ r ∣ Nat.card ↥(hallCoreOf S) := fun hd =>
      hr.one_lt.ne' (Nat.eq_one_of_dvd_coprimes hcop hd (hrU.mul_right _))
    have hrW₁ : ¬ r ∣ Nat.card ↥W₁ := fun hd =>
      not_dvd_sub_one_and_self hr.one_lt (hd.trans hdvdW) hrU hU1
    obtain ⟨R0, hR0U, hxR0, hR0c⟩ := exists_isSylow_mem_of_orderOf_eq hr hxU hxord
    have hR0syl : Nat.card ↥R0 = r ^ (Nat.card ↥S).factorization r := by
      rw [hR0c]; congr 1
      rw [hsemiS.natCard_eq_mul, hsemiUW.natCard_eq_mul,
        Nat.factorization_mul Nat.card_pos.ne'
          (Nat.mul_ne_zero Nat.card_pos.ne' Nat.card_pos.ne'),
        Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne']
      simp only [Finsupp.coe_add, Pi.add_apply]
      rw [Nat.factorization_eq_zero_of_not_dvd hrH, Nat.factorization_eq_zero_of_not_dvd hrW₁]
      simp
    have hR0S : R0 ≤ S := hR0U.trans hUS
    have hR0HL : R0 ≤ CFSG.FeitThompson.hallCoreIn L := hR0U.trans hsetup.le_hallCoreIn_L
    have hR0bot : R0 ≠ ⊥ := fun h => by
      rw [h, Subgroup.mem_bot] at hxR0
      rw [hxR0, orderOf_one] at hxord
      exact hr.one_lt.ne hxord
    have : IsMulCommutative ↥U := hUcomm
    have hR0comm : IsMulCommutative ↥R0 := isMulCommutative_of_le hR0U
    have := hG.isSimpleGroup
    have hrank : 3 ∉ elementaryAbelianRanks r ↥R0 := by
      rw [← elementaryAbelianPRank_le_two_iff hr.one_lt]
      exact CFSG.FeitThompson.Proofs.elementaryAbelianPRank_le_two_of_le_of_le
        hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hsetup.isCoatom_S
        hsetup.isCoatom_L (ne_L_of_isPairedSupportingSetup h₂ hG hsetup) hR0S
        (hR0HL.trans (CFSG.FeitThompson.hallCoreIn_le L)) r
    have hBcard : Nat.card ↥(CFSG.FeitThompson.conjSubgroup W₂ y) = p := by
      rw [CFSG.FeitThompson.conjSubgroup_eq]
      exact Subgroup.card_map_of_injective (MulAut.conj y⁻¹).injective
    have hbound : p ≤ r + 1 := by
      refine prime_le_succ_of_centralizer_le_of_free_action hpp hr ?_
        (le_inf hR0S hR0HL) hR0bot hR0comm hR0syl hrank hxR0 hxS ?_ hBcard ?_
      · exact isNilpotent_hallCoreOf L
      · exact ((le_sup_right : CFSG.FeitThompson.conjSubgroup W₂ y ≤ _).trans
          hsetup.isInternalSemidirectProduct.right_le).trans
          (le_normalizer_map_subtype_hallCore L)
      · intro b hb hb1
        rw [inf_comm]
        exact hsetup.centralizer_eq_bot b
          ((le_sup_right : CFSG.FeitThompson.conjSubgroup W₂ y ≤ _) hb) hb1
    omega

theorem eq_bot_or_eq_hallCoreIn_of_forall_conjSubgroup_le
    (h₁ : CFSG.FeitThompson.Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (h₃ : CFSG.FeitThompson.Statements.FTS_type_II_extended_support_ti.{u})
    (hG : CFSG.FeitThompson.IsOddSimpleMinimal G) {S T L U V W₁ W₂ : Subgroup G} {y : G}
    (hsetup : CFSG.FeitThompson.IsPairedSupportingSetup S T L U V W₁ W₂ y) {K : Subgroup G}
    (hK : K ≤ CFSG.FeitThompson.hallCoreIn S)
    (hinv : ∀ u ∈ U, CFSG.FeitThompson.conjSubgroup K u ≤ K) :
    K = ⊥ ∨ K = CFSG.FeitThompson.hallCoreIn S := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨hKbot, hKtop⟩ := hcon
  have hinv' : ∀ x ∈ U, ∀ z ∈ K, x * z * x⁻¹ ∈ K := by
    intro x hx z hz
    refine hinv x⁻¹ (U.inv_mem hx) ?_
    refine CFSG.FeitThompson.mem_conjSubgroup.2 ?_
    simpa [mul_assoc] using hz
  obtain ⟨hq3, hUcard, hAodd, hA1⟩ :=
    eq_three_of_forall_conj_mem h₁ h₂ hG hsetup.isCoatom_S hsetup.config_S hK hKbot hKtop hinv'
  exact absurd (natCard_W₁_ne_three_of_isPairedSupportingSetup h₂ h₃ hG hsetup hq3 hUcard hAodd
    hA1) not_false

end Core

end PairedFullSupportFieldAction

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open CFSG.FeitThompson.PairedFullSupportFieldAction

public section

universe u

theorem FNI_paired_full_support_forces_field_action
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u})
    (h₃ : Statements.FTS_type_II_extended_support_ti.{u}) :
    Statements.FNI_paired_full_support_forces_field_action.{u} := by
  intro G _ _ hG S T L U V W₁ W₂ y hsetup K hK hinv
  exact eq_bot_or_eq_hallCoreIn_of_forall_conjSubgroup_le h₁ h₂ h₃ hG hsetup hK hinv

end

end CFSG.FeitThompson.Proofs
