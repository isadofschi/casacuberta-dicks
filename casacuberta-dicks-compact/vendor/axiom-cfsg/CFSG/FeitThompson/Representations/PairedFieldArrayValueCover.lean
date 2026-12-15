/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PairedFieldArrayValueCover.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.FieldPConfigurationPrimeSupport
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.OrderedFieldPairOrderEstimates
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.CharacterMultiplicitiesIrreducibility
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.SignedCyclicTIArrayCoprimeNonvanishing
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
public import CFSG.FeitThompson.Representations.TypeIPBridgeOrthogonality
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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

open _root_.Subgroup
open CFSG.FeitThompson
open _root_.CFSG.FeitThompson.Proofs
open scoped Pointwise

attribute [local instance] _root_.CFSG.FeitThompson.Proofs.subgroupFintype

variable {G : Type*} [Group G]

@[expose] def irrOfIrrIndexing {X : Subgroup G} {I : Type*} {α : I → (↥X → ℂ)} {i₀ : I}
    (hα : IsIrrIndexing X α i₀) (i : I) : Irr ↥X :=
  ⟨α i, by rw [← hα.2.1]; exact Set.mem_range_self _⟩

theorem coe_irrOfIrrIndexing {X : Subgroup G} {I : Type*} {α : I → (↥X → ℂ)} {i₀ : I}
    (hα : IsIrrIndexing X α i₀) (i : I) :
    ((irrOfIrrIndexing hα i : Irr ↥X) : ↥X → ℂ) = α i := rfl

@[expose] noncomputable def equivIrrOfIrrIndexing {X : Subgroup G} {I : Type*}
    {α : I → (↥X → ℂ)} {i₀ : I} (hα : IsIrrIndexing X α i₀) : I ≃ Irr ↥X :=
  Equiv.ofBijective (irrOfIrrIndexing hα)
    ⟨fun _ _ h => hα.1 (congrArg Subtype.val h), fun χ => by
      obtain ⟨i, hi⟩ : (χ : ↥X → ℂ) ∈ Set.range α := by rw [hα.2.1]; exact χ.2
      exact ⟨i, Subtype.ext hi⟩⟩

theorem equivIrrOfIrrIndexing_apply {X : Subgroup G} {I : Type*}
    {α : I → (↥X → ℂ)} {i₀ : I} (hα : IsIrrIndexing X α i₀) (i : I) :
    equivIrrOfIrrIndexing hα i = irrOfIrrIndexing hα i := rfl

theorem eta_eq_prodCharEta_of_isWitnessedPConfiguration
    [Fintype G] {S U W₁ W₂ : Subgroup G} {I J : Type*}
    {α : I → (↥W₁ → ℂ)} {β : J → (↥W₂ → ℂ)} {i₀ : I} {j₀ : J}
    {w : I → J → (↥(W₁ ⊔ W₂) → ℂ)} {ω : (↥(W₁ ⊔ W₂) → ℂ) →ₗ[ℂ] (G → ℂ)}
    {η : I → J → (G → ℂ)}
    (hodd : Odd (Nat.card G)) (hc : IsWitnessedPConfiguration S U W₁ W₂)
    (hα : IsIrrIndexing W₁ α i₀) (hβ : IsIrrIndexing W₂ β j₀)
    (hw : IsProductCharFamily W₁ W₂ α β w) (hω : IsOmegaMap W₁ W₂ ω)
    (hη : ∀ i j, η i j = ω (w i j)) (i : I) (j : J) :
    η i j = (isCyclicTIPair_of_isWitnessedPConfiguration hodd hc).prodCharEta
      (omegaCF ω hω) (irrOfIrrIndexing hα i) (irrOfIrrIndexing hβ j) := by
  set hW := isCyclicTIPair_of_isWitnessedPConfiguration hodd hc with hWdef
  have hwij : w i j = hW.prodChar (α i) (β j) := by
    funext z
    have hz2 : (z : G) ∈ ((W₁ : Set G) * (W₂ : Set G)) := by rw [hW.mul_eq]; exact z.2
    obtain ⟨x, hx, y, hy, hxy⟩ := Set.mem_mul.1 hz2
    have hz : z = ⟨x * y, by rw [hxy]; exact z.2⟩ := Subtype.ext hxy.symm
    rw [hz, hw i j ⟨x, hx⟩ ⟨y, hy⟩, hW.prodChar_apply_mul]
  rw [IsCyclicTIPair.prodCharEta_eq_coe_apply, coe_omegaCF,
    IsCyclicTIPair.coe_basisProdIrr_apply, hη i j, hwij, coe_irrOfIrrIndexing,
    coe_irrOfIrrIndexing]

theorem sum_eq_signedProdCharEtaSum [Fintype G] {S U W₁ W₂ : Subgroup G} {I J : Type*}
    [Fintype I] [Fintype J]
    {α : I → (↥W₁ → ℂ)} {β : J → (↥W₂ → ℂ)} {i₀ : I} {j₀ : J}
    {w : I → J → (↥(W₁ ⊔ W₂) → ℂ)} {ω : (↥(W₁ ⊔ W₂) → ℂ) →ₗ[ℂ] (G → ℂ)}
    {η : I → J → (G → ℂ)}
    (hodd : Odd (Nat.card G)) (hc : IsWitnessedPConfiguration S U W₁ W₂)
    (hα : IsIrrIndexing W₁ α i₀) (hβ : IsIrrIndexing W₂ β j₀)
    (hw : IsProductCharFamily W₁ W₂ α β w) (hω : IsOmegaMap W₁ W₂ ω)
    (hη : ∀ i j, η i j = ω (w i j)) (ε : I → J → ℂ) (g : G) :
    ∑ i : I, ∑ j : J, ε i j * η i j g
      = (isCyclicTIPair_of_isWitnessedPConfiguration hodd hc).signedProdCharEtaSum
          (omegaCF ω hω)
          (fun pr => ε ((equivIrrOfIrrIndexing hα).symm pr.1)
            ((equivIrrOfIrrIndexing hβ).symm pr.2)) g := by
  have hW := isCyclicTIPair_of_isWitnessedPConfiguration hodd hc
  have hfl := hW.finite_left
  have hfr := hW.finite_right
  have : Fintype (Irr ↥W₁ × Irr ↥W₂) := Fintype.ofFinite _
  have h1 : ∑ i : I, ∑ j : J, ε i j * η i j g
      = ∑ pr : I × J, ε pr.1 pr.2 * η pr.1 pr.2 g := by rw [Fintype.sum_prod_type]
  have h2 : ∑ pr : I × J, ε pr.1 pr.2 * η pr.1 pr.2 g
      = ∑ pr : Irr ↥W₁ × Irr ↥W₂,
          ε ((equivIrrOfIrrIndexing hα).symm pr.1) ((equivIrrOfIrrIndexing hβ).symm pr.2) *
            (isCyclicTIPair_of_isWitnessedPConfiguration hodd hc).prodCharEta
              (omegaCF ω hω) pr.1 pr.2 g := by
    refine Fintype.sum_equiv
      (Equiv.prodCongr (equivIrrOfIrrIndexing hα) (equivIrrOfIrrIndexing hβ)) _ _ (fun pr => ?_)
    obtain ⟨i, j⟩ := pr
    simp only [Equiv.prodCongr_apply, Prod.map_apply, Equiv.symm_apply_apply]
    rw [eta_eq_prodCharEta_of_isWitnessedPConfiguration hodd hc hα hβ hw hω hη i j]
    rfl
  rw [IsCyclicTIPair.signedProdCharEtaSum_apply]
  exact h1.trans h2

theorem satSet_subset_satSet {A B : Set G} (h : A ⊆ B) : satSet A ⊆ satSet B := by
  intro x hx
  obtain ⟨g, y, hy, rfl⟩ := mem_satSet_iff.1 hx
  exact mem_satSet_iff.2 ⟨g, ⟨y, h hy, rfl⟩⟩

theorem satSet_union (A B : Set G) : satSet (A ∪ B) = satSet A ∪ satSet B := by
  refine Set.Subset.antisymm (fun x hx => ?_) ?_
  · obtain ⟨g, y, hy, rfl⟩ := mem_satSet_iff.1 hx
    rcases hy with hy | hy
    · exact Or.inl (mem_satSet_iff.2 ⟨g, ⟨y, hy, rfl⟩⟩)
    · exact Or.inr (mem_satSet_iff.2 ⟨g, ⟨y, hy, rfl⟩⟩)
  · exact Set.union_subset (satSet_subset_satSet Set.subset_union_left)
      (satSet_subset_satSet Set.subset_union_right)

theorem sharp_subset_sharp {X Y : Subgroup G} (h : X ≤ Y) :
    CFSG.FeitThompson.sharp X ⊆ CFSG.FeitThompson.sharp Y :=
  fun _ hx => ⟨h hx.1, hx.2⟩

theorem sharp_sup_subset (W₁ W₂ : Subgroup G) :
    CFSG.FeitThompson.sharp (W₁ ⊔ W₂) ⊆
      CFSG.FeitThompson.sharp W₁ ∪ CFSG.FeitThompson.sharp W₂ ∪ cyclicTIset W₁ W₂ := by
  rintro x ⟨hxW, hx1⟩
  by_cases h1 : x ∈ W₁
  · exact Or.inl (Or.inl ⟨h1, hx1⟩)
  by_cases h2 : x ∈ W₂
  · exact Or.inl (Or.inr ⟨h2, hx1⟩)
  · exact Or.inr (mem_cyclicTIset.2 ⟨hxW, h1, h2⟩)

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson CFSG.FeitThompson
open scoped Pointwise

universe u

attribute [local instance] CFSG.FeitThompson.Proofs.subgroupFintype

theorem FBG_paired_field_array_value_cover
    (h₁ : Statements.FCH_type_p_action_kernel_ratio.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u}) :
    Statements.FBG_paired_field_array_value_cover.{u} := by
  intro G _ _ hG S T U V W₁ W₂ hS hT hST hcS hcT P Q hP hQ p q u v hp hq _hu _hv
    hpp hqp hpo hqo hlt hEA hirr I J _ _ α β i₀ j₀ hα hβ w hw ω hω η hη E hE D f _hf ε hε hfD g hg
  have hFBG : IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsetup : IsOppositeSupportingSetup S T U V W₁ W₂ p q :=
    { isCoatom_S := hS, isCoatom_T := hT, ne := hST, pconfig_S := hcS, pconfig_T := hcT
      natCard_W₂ := hp.symm, natCard_W₁ := hq.symm, prime_p := hpp, prime_q := hqp
      odd_p := hpo, odd_q := hqo, lt := hlt
      irreducible := by rw [← hP]; exact ⟨hEA, hirr⟩ }
  have hirrT : IsIrreducibleConjAction V (hallCoreIn T) q :=
    (FBG_ordered_field_pair_order_estimates.{u} h₁ h₂ G hFBG S T U V W₁ W₂ p q hsetup).1
  have hdet := FBG_field_p_configuration_prime_support.{u} h₁ h₂ G hFBG
  have hW₂P : W₂ ≤ P := by rw [hP]; exact hcS.le_hallCore_W₂
  have hW₁Q : W₁ ≤ Q := by rw [hQ]; exact hcT.le_hallCore_W₂
  rw [Set.mem_union, not_or] at hg
  obtain ⟨hgD, hgE⟩ := hg
  rw [hE, Set.mem_union, not_or, Set.mem_union, not_or] at hgE
  obtain ⟨⟨hgP, hgQ⟩, hgV⟩ := hgE
  have hgW : g ∉ CFSG.FeitThompson.sat (CFSG.FeitThompson.sharp (W₁ ⊔ W₂)) := by
    intro hc
    have h3 := satSet_subset_satSet (sharp_sup_subset W₁ W₂) hc
    rw [satSet_union, satSet_union] at h3
    rcases h3 with (h4 | h4) | h4
    · exact hgQ (satSet_subset_satSet (sharp_subset_sharp hW₁Q) h4)
    · exact hgP (satSet_subset_satSet (sharp_subset_sharp hW₂P) h4)
    · exact hgV h4
  have hcopP : Nat.Coprime (orderOf g) p :=
    hdet S U W₁ W₂ p hS hcS hp.symm hpp (by rw [← hP]; exact ⟨hEA, hirr⟩) g
      (by rw [hP] at hgP; exact hgP) hgW
  have hcopQ : Nat.Coprime (orderOf g) q :=
    hdet T V W₂ W₁ q hT hcT hq.symm hqp hirrT g (by rw [hQ] at hgQ; exact hgQ)
      (by rw [sup_comm]; exact hgW)
  have hW := isCyclicTIPair_of_isWitnessedPConfiguration hG.odd_natCard hcS
  have hcopW : (orderOf g).Coprime (Nat.card ↥(W₁ ⊔ W₂)) := by
    rw [hW.natCard_eq_mul, ← hq, ← hp]
    exact Nat.Coprime.mul_right hcopQ hcopP
  have hεpsign : ∀ pr : Irr ↥W₁ × Irr ↥W₂,
      ε ((equivIrrOfIrrIndexing hα).symm pr.1) ((equivIrrOfIrrIndexing hβ).symm pr.2) = 1 ∨
      ε ((equivIrrOfIrrIndexing hα).symm pr.1) ((equivIrrOfIrrIndexing hβ).symm pr.2) = -1 :=
    fun _ => hε _ _
  have hkey := hW.one_le_sq_norm_signedProdCharEtaSum_apply
    (isCyclicTIIsometry_omegaCF ω hω) hεpsign hcopW
  rw [hfD g hgD, sum_eq_signedProdCharEtaSum hG.odd_natCard hcS hα hβ hw hω hη ε g]
  exact hkey

end

end CFSG.FeitThompson.Proofs
