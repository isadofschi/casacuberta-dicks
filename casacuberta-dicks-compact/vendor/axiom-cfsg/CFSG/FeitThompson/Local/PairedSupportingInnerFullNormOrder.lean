/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PairedSupportingInnerFullNormOrder.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AllTypeIKernelPartition
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PCoreLinearAlternativePConfiguration
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PairedFullSupportForcesFieldAction
import CFSG.FeitThompson.Local.PairedSupportingCrossedAlternatives
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.TypePFieldInnerComplementOrder
import CFSG.FeitThompson.Local.TypePInnerActionFaithful
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.FinalAlternativeFullNormQuotient
import CFSG.FeitThompson.OddOrder.GeometricSumCongruences
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.MobiusNormIteration
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedPointFreeComplementOrderBounds
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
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
public import Mathlib.Algebra.Order.Star.Rat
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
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

namespace PairedSupportingInnerNorm

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open CFSG.FeitThompson.Prep05

variable {G : Type*} [Group G]

theorem isIrreducibleLinear_map_of_conj_minimal {S U H : Subgroup G}
    (hHS : S ≤ normalizer (H : Set G)) {p : ℕ} {Vm : Type*} [AddCommGroup Vm]
    [Module (ZMod p) Vm] {e : ↥H ≃* Multiplicative Vm} {ρ : ↥S →* (Vm ≃ₗ[ZMod p] Vm)}
    (hρ : IsConjModule p H S Vm e ρ) (hUS : U ≤ S)
    (hmin : ∀ K : Subgroup G, K ≤ H → (∀ x ∈ U, ∀ z ∈ K, x * z * x⁻¹ ∈ K) → K = ⊥ ∨ K = H) :
    IsIrreducibleLinear ((U.subgroupOf S).map ρ) := by
  intro W hW
  have hinv : ∀ x ∈ U, ∀ z ∈ CFSG.FeitThompson.Proofs.subgroupOfSubmodule e W,
      x * z * x⁻¹ ∈ CFSG.FeitThompson.Proofs.subgroupOfSubmodule e W := by
    intro x hx z hz
    obtain ⟨hzH, hzW⟩ := CFSG.FeitThompson.Proofs.mem_subgroupOfSubmodule.1 hz
    refine CFSG.FeitThompson.Proofs.mem_subgroupOfSubmodule.2
      ⟨CFSG.FeitThompson.Proofs.conj_mem_of_le_normalizer hHS (hUS hx) hzH, ?_⟩
    rw [← CFSG.FeitThompson.Proofs.toAdd_e_conj hρ hHS ⟨x, hUS hx⟩ ⟨z, hzH⟩]
    exact hW _ (Subgroup.mem_map.2 ⟨⟨x, hUS hx⟩, Subgroup.mem_subgroupOf.2 hx, rfl⟩) _ hzW
  rcases hmin _ (CFSG.FeitThompson.Proofs.subgroupOfSubmodule_le e W) hinv with hK | hK
  · exact Or.inl (CFSG.FeitThompson.Proofs.subgroupOfSubmodule_eq_bot_iff.1 hK)
  · exact Or.inr (CFSG.FeitThompson.Proofs.subgroupOfSubmodule_eq_top_iff.1 hK)

theorem forall_conjSubgroup_le_of_forall_conj_mem {U K : Subgroup G}
    (hinv : ∀ x ∈ U, ∀ z ∈ K, x * z * x⁻¹ ∈ K) :
    ∀ u ∈ U, _root_.CFSG.FeitThompson.conjSubgroup K u ≤ K := by
  intro u hu x hx
  have hx' : u * x * u⁻¹ ∈ K := _root_.CFSG.FeitThompson.mem_conjSubgroup'.1 hx
  have h2 := hinv u⁻¹ (U.inv_mem hu) _ hx'
  rwa [show u⁻¹ * (u * x * u⁻¹) * u⁻¹⁻¹ = x by group] at h2

theorem natCard_dvd_natCard_sub_one_of_free [Finite G] {A B : Subgroup G}
    (hnorm : B ≤ normalizer (A : Set G)) (hfree : IsFixedPointFreeOn A B) :
    Nat.card ↥B ∣ Nat.card ↥A - 1 :=
  card_dvd_card_sub_one_of_fixedPointFree (φ := conjOnNormalized A hnorm)
    fun b hb => CFSG.FeitThompson.Proofs.fixedPointFree_conjOnNormalized hnorm hfree b.2
      fun h => hb (Subtype.ext h)

theorem isFixedPointFreeOn_of_centralizer_eq_bot {A B : Subgroup G}
    (h : ∀ b ∈ B, b ≠ 1 → A ⊓ centralizer ({b} : Set G) = ⊥) : IsFixedPointFreeOn A B := by
  intro b hb hb1
  rw [centralizerIn_eq, CFSG.FeitThompson.Proofs.centralizer_zpowers_eq]
  exact h b hb hb1

theorem natCard_mul_relIndex [Finite G] {A B : Subgroup G} (hAB : A ≤ B) :
    Nat.card ↥A * A.relIndex B = Nat.card ↥B := by
  rw [Subgroup.relIndex, ← Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAB).toEquiv]
  exact Subgroup.card_mul_index _

open Finset in
theorem cast_geomSum_mul_sub_one {p q : ℕ} (hp : 1 ≤ p) :
    ((∑ i ∈ range q, p ^ i : ℕ) : ℚ) * ((p : ℚ) - 1) = (p : ℚ) ^ q - 1 := by
  have hcast := congrArg (fun n : ℕ => (n : ℚ)) (sum_range_pow_mul_sub_one (p := p) hp q)
  push_cast [Nat.cast_sub hp] at hcast
  push_cast
  linarith

theorem div_le_sub_one_of_sub_one_le_mul {v k : ℕ} (hk : 0 < k) (h : v - 1 ≤ k * (k - 1)) :
    (v - 1) / k ≤ k - 1 := by
  calc (v - 1) / k ≤ (k * (k - 1)) / k := Nat.div_le_div_right h
    _ = k - 1 := Nat.mul_div_cancel_left _ hk

end PairedSupportingInnerNorm

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.PairedSupportingInnerNorm
open CFSG.FeitThompson.Prep05

universe u

theorem FNI_paired_supporting_inner_full_norm_order
    (h₁ : Statements.FCH_actual_type_I_crossed_control.{u})
    (h₂ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₃ : Statements.FNI_paired_supporting_maxima_nonconjugate.{u})
    (h₄ : Statements.FNI_type_p_elementary_core_structure.{u})
    (h₅ : Statements.FTS_type_II_extended_support_ti.{u}) :
    Statements.FNI_paired_supporting_inner_full_norm_order.{u} := by
  intro G _ _ hG S T L U V W₁ W₂ y hsetup hIL heL M hM hIM hHM heM νL φL βL hLdata νM φM βM hMdata
  have hG5 : IsMinimalSimpleOdd G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  set p := Nat.card ↥W₂ with hp
  set q := Nat.card ↥W₁ with hq
  obtain ⟨-, hpp, hqq, hop, hoq, -, -, -, -, hsemiUW, -, hfreeUW, hmod, -⟩ :=
    h₄ G hG5 S U W₁ W₂ hsetup.isCoatom_S hsetup.config_S p q rfl rfl
  have hqp : q < p := hsetup.natCard_lt
  obtain ⟨Vm, _, _, -, ⟨e⟩⟩ := hmod
  have hHS : S ≤ normalizer ((hallCoreOf S : Subgroup G) : Set G) :=
    le_normalizer_map_subtype_hallCore S
  have hρ := isConjModule_conjLinear p hHS e
  have hminK : ∀ K : Subgroup G, K ≤ hallCoreOf S →
      (∀ x ∈ U, ∀ z ∈ K, x * z * x⁻¹ ∈ K) → K = ⊥ ∨ K = hallCoreOf S := fun K hK hinv =>
    FNI_paired_full_support_forces_field_action.{u} h₂ h₄ h₅ G hG S T L U V W₁ W₂ y hsetup
      K hK (forall_conjSubgroup_le_of_forall_conj_mem hinv)
  have hirr := isIrreducibleLinear_map_of_conj_minimal hHS hρ hsetup.config_S.le_M_E hminK
  obtain ⟨-, hqdvd, hqndvd⟩ :=
    FNI_type_p_field_inner_complement_order.{u, u} h₂ h₄ G hG5 S U W₁ W₂ hsetup.isCoatom_S
      hsetup.config_S p q ((p ^ q - 1) / (p - 1)) rfl rfl rfl Vm e _ hρ hirr
  set N : ℕ := ∑ i ∈ Finset.range q, p ^ i with hN
  have hNeq : (p ^ q - 1) / (p - 1) = N := eq_geomSum_of_eq_div hpp rfl
  have horder : Nat.card ↥U = N ∨ (p ≡ 1 [MOD q] ∧ q * Nat.card ↥U = N) := by
    by_cases hd : q ∣ p - 1
    · obtain ⟨hqN, hu⟩ := hqdvd hd
      rw [hNeq] at hqN hu
      exact Or.inr ⟨((Nat.modEq_iff_dvd' hpp.one_le).2 hd).symm,
        by rw [hu, Nat.mul_div_cancel' hqN]⟩
    · exact Or.inl (by rw [← hNeq]; exact hqndvd hd)
  set H : Subgroup G := CFSG.FeitThompson.hallCoreIn L with hHdef
  have hUH : U ≤ H := hsetup.le_hallCoreIn_L
  have hux : Nat.card ↥U * U.relIndex H = Nat.card ↥H := natCard_mul_relIndex hUH
  have hHodd : Odd (Nat.card ↥H) :=
    hG.odd_natCard.of_dvd_nat (Subgroup.card_subgroup_dvd_card H)
  have hxodd : Odd (U.relIndex H) := hHodd.of_dvd_nat ⟨Nat.card ↥U, by rw [← hux]; ring⟩
  have hEnorm : (W₁ ⊔ CFSG.FeitThompson.conjSubgroup W₂ y) ≤ normalizer (H : Set G) :=
    hsetup.isInternalSemidirectProduct.right_le.trans
      hsetup.isInternalSemidirectProduct.le_normalizer
  have hEfree : IsFixedPointFreeOn H (W₁ ⊔ CFSG.FeitThompson.conjSubgroup W₂ y) :=
    isFixedPointFreeOn_of_centralizer_eq_bot hsetup.centralizer_eq_bot
  have hEcard : Nat.card ↥(W₁ ⊔ CFSG.FeitThompson.conjSubgroup W₂ y : Subgroup G) = p * q := by
    rw [← relIndex_eq_natCard_of_isInternalSemidirectProduct
      hsetup.isInternalSemidirectProduct]
    exact heL
  have hpqdvd : p * q ∣ Nat.card ↥H - 1 := by
    rw [← hEcard]; exact natCard_dvd_natCard_sub_one_of_free hEnorm hEfree
  have hHpos : 0 < Nat.card ↥H := Nat.card_pos
  have hhp : Nat.card ↥H ≡ 1 [MOD p] :=
    ((Nat.modEq_iff_dvd' hHpos).2 (dvd_trans (Dvd.intro q rfl) hpqdvd)).symm
  have hhq : Nat.card ↥H ≡ 1 [MOD q] :=
    ((Nat.modEq_iff_dvd' hHpos).2 (dvd_trans (Dvd.intro_left p rfl) hpqdvd)).symm
  have huq : Nat.card ↥U ≡ 1 [MOD q] :=
    ((Nat.modEq_iff_dvd' Nat.card_pos).2 (natCard_dvd_natCard_sub_one_of_free
      (le_sup_right.trans hsemiUW.le_normalizer) hfreeUW)).symm
  have hbound : (Nat.card ↥H - 1) / (p * q) ≤ p * q - 1 ∨ (q = 3 ∧ p = 5) := by
    rcases FNI_paired_supporting_crossed_alternatives.{u} h₁ h₂ h₃ h₄ G hG S T L U V W₁ W₂ y
      hsetup hIL heL M hM hIM hHM heM νL φL βL hLdata νM φM βM hMdata with ⟨-, hb⟩ | ⟨-, h3, h5⟩
    · refine Or.inl (div_le_sub_one_of_sub_one_le_mul (Nat.mul_pos hpp.pos hqq.pos) ?_)
      refine sub_one_le_mul_of_div_le (Nat.mul_pos hpp.pos hqq.pos) Nat.card_pos ?_
      push_cast
      exact hb
    · exact Or.inr ⟨h3, h5⟩
  have hu : Nat.card ↥U = N :=
    eq_geomSum_of_order_alternatives hpp hqq hop hoq hqp hxodd hux.symm hhp hhq huq horder hbound
  have hp1 : (1 : ℚ) < (p : ℚ) := by exact_mod_cast hpp.one_lt
  rw [hu, eq_div_iff (by linarith)]
  exact cast_geomSum_mul_sub_one hpp.one_le

end

end CFSG.FeitThompson.Proofs
