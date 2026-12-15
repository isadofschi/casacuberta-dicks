/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OverlapKappaFixedLineOrderPosition.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedNormalSylow
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
import CFSG.FeitThompson.Local.ExceptionalPrimeFixedConfiguration
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaFixedSubgroupDerivedAndHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.Omega1CentralizerCommutatorBound
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.TypeIIIVCoreAbelianizationBound
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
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
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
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
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Presheaf

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem inf_eq_bot_of_natCard_prime_of_ne [Finite G] {A B : Subgroup G} {a b : ℕ}
    (ha : a.Prime) (hb : b.Prime) (hA : Nat.card ↥A = a) (hB : Nat.card ↥B = b) (hne : A ≠ B) :
    A ⊓ B = ⊥ := by
  by_contra hbot
  have hdvdA : Nat.card ↥(A ⊓ B : Subgroup G) ∣ a := hA ▸ Subgroup.card_dvd_of_le inf_le_left
  have hdvdB : Nat.card ↥(A ⊓ B : Subgroup G) ∣ b := hB ▸ Subgroup.card_dvd_of_le inf_le_right
  have hne1 : Nat.card ↥(A ⊓ B : Subgroup G) ≠ 1 := fun h => hbot (Subgroup.card_eq_one.1 h)
  have heqA : Nat.card ↥(A ⊓ B : Subgroup G) = a := ((Nat.dvd_prime ha).1 hdvdA).resolve_left hne1
  have heqB : Nat.card ↥(A ⊓ B : Subgroup G) = b := ((Nat.dvd_prime hb).1 hdvdB).resolve_left hne1
  have h1 : (A ⊓ B : Subgroup G) = A :=
    Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [hA, heqA])
  have h2 : (A ⊓ B : Subgroup G) = B :=
    Subgroup.eq_of_le_of_card_ge inf_le_right (by rw [hB, heqB])
  exact hne (h1 ▸ h2)

theorem commutator_le_of_sup_eq_of_isMulCommutative {H P R : Subgroup G} (hPH : P ≤ H)
    (hRH : R ≤ H) (hsup : P ⊔ R = H) (hPn : (P.subgroupOf H).Normal)
    (hRab : IsMulCommutative ↥R) : ⁅H, H⁆ ≤ P := by
  have := hPn
  have hsup' : P.subgroupOf H ⊔ R.subgroupOf H = ⊤ :=
    CFSG.FeitThompson.Proofs.sup_subgroupOf_eq_top_of_sup_eq hPH hRH hsup
  have hRab' : IsMulCommutative ↥(R.subgroupOf H) := isMulCommutative_subgroupOf_of_le hRH hRab
  have key : _root_.commutator ↥H ≤ P.subgroupOf H := by
    have : IsMulCommutative ↥(R.subgroupOf H) := hRab'
    exact Subgroup.Normal.commutator_le_of_self_sup_commutative_eq_top hsup'
  have h2 := Subgroup.map_mono (f := H.subtype) key
  rwa [Subgroup.map_subtype_commutator, Subgroup.map_subgroupOf_eq_of_le hPH] at h2

theorem natCard_dvd_sub_one_of_forall_inf_centralizer [Finite G] {K Z C : Subgroup G}
    (hZnorm : K ≤ normalizer ((Z : Subgroup G) : Set G))
    (hC : ∀ k ∈ K, k ≠ 1 → Z ⊓ centralizer ({k} : Set G) ≤ C) (hCZ : C ⊓ Z = ⊥) :
    Nat.card ↥K ∣ Nat.card ↥Z - 1 := by
  refine natCard_dvd_natCard_sub_one_of_mulAut (conjOnNormalized Z hZnorm) ?_
  intro z hz k hk
  by_contra hk1
  have hk1' : (k : G) ≠ 1 := fun h => hk1 (Subtype.ext h)
  have hconj : (k : G) * (z : G) * (k : G)⁻¹ = (z : G) := by
    have h2 := congrArg (fun w : ↥Z => (w : G)) hk
    rwa [conjOnNormalized_apply_coe] at h2
  have hmem : (z : G) ∈ Z ⊓ centralizer ({(k : G)} : Set G) := by
    refine ⟨z.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 ?_⟩
    calc (z : G) * (k : G) = ((k : G) * (z : G) * (k : G)⁻¹) * (k : G) := by rw [hconj]
      _ = (k : G) * (z : G) := by group
  have hmem2 : (z : G) ∈ C ⊓ Z := ⟨hC (k : G) k.2 hk1' hmem, z.2⟩
  rw [hCZ, Subgroup.mem_bot] at hmem2
  exact hz (Subtype.ext hmem2)

private theorem fittingIn_eq_mixedFitting [Finite G] (M : Subgroup G) :
    CFSG.FeitThompson.fittingIn M = mixedFitting M := by
  rw [mixedFitting_eq]; exact rfl

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson

universe u

theorem FBG_overlap_kappa_fixed_line_order_position
    (h₁ : Statements.FBG_nonabelian_fitting_overlap_central_lines.{u})
    (h₂ : Statements.FBG_nonabelian_fitting_overlap_primary.{u})
    (h₃ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₄ : Statements.FNI_kappa_local_pair.{u})
    (h₅ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₆ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u}) :
    Statements.FBG_overlap_kappa_fixed_line_order_position.{u} := by
  intro G _ _ hG M hM g hg X hX hXbot H hH hHab K hKbot hKhall hHS hsd p hp P hP Z₀ hZ₀ Kstar
    hKstar
  have hamb : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hamb3 : CFSG.FeitThompson.Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsetup : CFSG.FeitThompson.IsFittingOverlapSetup M X g :=
    ⟨hM, hg, by rw [hX, fittingIn_eq_mixedFitting], hXbot⟩
  have hHab' : ¬ IsMulCommutative ↥(CFSG.FeitThompson.hallCoreIn M) := by rwa [← hH]
  obtain ⟨hpprime0, -, hZfam⟩ := h₁ G hamb M X g hsetup hHab'
  have hpprime : p.Prime := by rw [hp]; exact hpprime0
  have hpmem : p ∈ (Nat.card ↥X).primeFactors := by
    rw [← hp, hpprime.primeFactors]
    exact Finset.mem_singleton_self p
  obtain ⟨-, -, -, -, hRab, hdir, -⟩ := h₂ G hamb M X g hsetup hHab' p hpmem
  have hdir' : IsInternalDirectProduct H (pCoreIn p H) (pComplCoreIn p H) := by rw [hH]; exact hdir
  have hRab' : IsMulCommutative ↥(pComplCoreIn p H) := by rw [hH]; exact hRab
  have hPP' : P = pCoreIn p H := by rw [hP]
  have hHallPi : CFSG.FeitThompson.Prep03.IsHallPiOf (kappaPrimes M) K M :=
    isHallPiOf_of_isHallPiSubgroup_subgroupOf hKhall.1 hKhall.2
  have hκ : (kappaPrimes M).Nonempty := by
    obtain ⟨r, hr, hrd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥K)
      (fun h => hKbot (Subgroup.card_eq_one.1 h))
    exact ⟨r, hHallPi.2.1 r (Nat.mem_primeFactors.2 ⟨hr, hrd, Nat.card_pos.ne'⟩)⟩
  have hsdS : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) K := by rw [← hHS]; exact hsd
  have hsetupK : CFSG.FeitThompson.Prep03.IsKappaSetup G M K
      (CFSG.FeitThompson.Prep03.cent (sigmaCore M) (K : Set G))
      (K ⊔ CFSG.FeitThompson.Prep03.cent (sigmaCore M) (K : Set G)) :=
    { ambient := hamb3, isCoatom := hM, kappa_nonempty := hκ, isHall_K := hHallPi,
      A_eq := rfl, Z_eq := rfl }
  have hKstarA : Kstar = CFSG.FeitThompson.Prep03.cent (sigmaCore M) (K : Set G) := by
    rw [hKstar, hHS]; exact rfl
  have hKstarW : Kstar = CFSG.FeitThompson.centralizerWithin (sigmaCore M) K := by
    rw [hKstar, hHS]; exact rfl
  obtain ⟨hKcyc, hM'S, hAprime, -⟩ := h₆ G M K _ _ hsetupK
    (isSemidirect_of_isInternalSemidirectProduct hsdS)
  obtain ⟨-, -, hAle, hcentM'⟩ :=
    FBG_kappa_fixed_subgroup_derived_and_hall h₃ h₄ h₅ h₆ G hamb M K hM hKbot hKhall.1 hKhall.2
  have hM'H : (⁅M, M⁆ : Subgroup G) = H := by rw [hM'S, ← hHS]
  have hKstarHH : Kstar ≤ ⁅H, H⁆ := by
    rw [hKstarW]
    refine le_trans hAle ?_
    rw [hM'H]
    exact inf_le_right
  have hPsubNormal : ((pCoreIn p H).subgroupOf H).Normal := by
    have h1 : (pCoreIn p H).subgroupOf H = pCore p ↥H := by
      rw [pCoreIn_eq, Subgroup.subgroupOf,
        Subgroup.comap_map_eq_self_of_injective H.subtype_injective]
    rw [h1]
    infer_instance
  have hHHP : ⁅H, H⁆ ≤ pCoreIn p H :=
    commutator_le_of_sup_eq_of_isMulCommutative (pCoreIn_le p H) (pComplCoreIn_le p H)
      hdir'.sup_eq hPsubNormal hRab'
  have hKstarP : Kstar ≤ P := by rw [hPP']; exact le_trans hKstarHH hHHP
  have hKstarPrime : (Nat.card ↥Kstar).Prime := by rw [hKstarA]; exact hAprime
  have hcard : Nat.card ↥Kstar = p := by
    have := Fact.mk hpprime
    obtain ⟨n, hn⟩ := (IsPGroup.iff_card (p := p) (G := ↥(pCoreIn p H))).1
      (isPGroup_pCoreIn hpprime H)
    have hdvd : Nat.card ↥Kstar ∣ p ^ n := by
      rw [← hn]
      exact Subgroup.card_dvd_of_le (by rw [hPP'] at hKstarP; exact hKstarP)
    exact (Nat.prime_dvd_prime_iff_eq hKstarPrime hpprime).1
      (hKstarPrime.dvd_of_dvd_pow hdvd)
  have hZfam' : ∀ q ∈ (Nat.card ↥H).primeFactors, ∃ Zq : Subgroup G,
      (Zq : Set G) = pTorsionSet q (centreIn (pCoreIn q H)) ∧
        (Zq.subgroupOf H).Characteristic ∧ Nat.card ↥Zq = q := by
    rw [hH]; exact hZfam
  have hZle : ∀ (q : ℕ) (Zq : Subgroup G),
      (Zq : Set G) = pTorsionSet q (centreIn (pCoreIn q H)) → Zq ≤ H := by
    intro q Zq hset z hz
    have h1 : z ∈ pTorsionSet q (centreIn (pCoreIn q H)) := by rw [← hset]; exact hz
    exact pCoreIn_le q H (centreIn_le _ (mem_pTorsionSet.1 h1).1)
  have hKnormH : K ≤ normalizer ((H : Subgroup G) : Set G) := by
    rw [hHS]; exact le_trans hKhall.1 (le_normalizer_sigmaCore M)
  have hfree : ∀ q ∈ (Nat.card ↥H).primeFactors, ∀ Zq : Subgroup G, Zq ≤ H →
      (Zq.subgroupOf H).Characteristic → Nat.card ↥Zq = q → Kstar ≠ Zq →
      Nat.card ↥K ∣ q - 1 := by
    intro q hq Zq hZqH hZqchar hZqcard hne
    have := hZqchar
    have hnorm : K ≤ normalizer ((Zq : Subgroup G) : Set G) := by
      have h2 := le_normalizer_map_subtype_of_characteristic (M := H) (Zq.subgroupOf H) hKnormH
      rwa [Subgroup.map_subgroupOf_eq_of_le hZqH] at h2
    have hinf : Kstar ⊓ Zq = ⊥ :=
      inf_eq_bot_of_natCard_prime_of_ne hpprime (Nat.prime_of_mem_primeFactors hq) hcard
        hZqcard hne
    have hdvd : Nat.card ↥K ∣ Nat.card ↥Zq - 1 := by
      refine natCard_dvd_sub_one_of_forall_inf_centralizer hnorm ?_ hinf
      intro k hk hk1 z hz
      have hz1 : z ∈ (⁅M, M⁆ : Subgroup G) ⊓ centralizer ({k} : Set G) :=
        ⟨by rw [hM'H]; exact hZqH hz.1, hz.2⟩
      have heq := hcentM' k hk hk1
      rw [hKstarW, ← heq]
      exact hz1
    rwa [hZqcard] at hdvd
  refine ⟨hpprime, hKcyc, hcard, hKstarP, ?_⟩
  by_cases hcase : Nat.card ↥K ∣ p - 1
  ·
    left
    intro q hq
    by_cases hqp : q = p
    · rwa [hqp]
    · obtain ⟨Zq, hZqset, hZqchar, hZqcard⟩ := hZfam' q hq
      refine hfree q hq Zq (hZle q Zq hZqset) hZqchar hZqcard ?_
      intro hKZ
      exact hqp (by rw [← hZqcard, ← hKZ]; exact hcard)
  ·
    right
    refine ⟨?_, hcase⟩
    have hpH : p ∈ (Nat.card ↥H).primeFactors := by
      refine Nat.mem_primeFactors.2 ⟨hpprime, ?_, Nat.card_pos.ne'⟩
      rw [← hcard]
      exact Subgroup.card_dvd_of_le (le_trans hKstarP (by rw [hPP']; exact pCoreIn_le p H))
    obtain ⟨Zp, hZpset, hZpchar, hZpcard⟩ := hZfam' p hpH
    have hKZ : Kstar = Zp := by
      by_contra hne
      exact hcase (hfree p hpH Zp (hZle p Zp hZpset) hZpchar hZpcard hne)
    rw [hKZ, hZpset, hZ₀, hPP']
    ext z
    rw [mem_pTorsionSet, centreIn_eq]
    exact Iff.rfl

end CFSG.FeitThompson.Proofs

end
