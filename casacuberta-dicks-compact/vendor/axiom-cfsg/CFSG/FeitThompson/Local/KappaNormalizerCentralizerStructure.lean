/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaNormalizerCentralizerStructure.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.ProductSubgroupsCardinality
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaFixedSubgroupDerivedAndHall
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
import CFSG.FeitThompson.Local.KappaResidualLocalNormalizer
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NormalProductCoprimeNormalizerFactorization
import CFSG.FeitThompson.Local.PComplCoreCentralizerInAmbient
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaTauThreePrimesDerivedContainment
import CFSG.FeitThompson.Local.Tau13NonregularLineNormalizerSigma
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup
open CFSG.FeitThompson.Prep03

universe u

variable {G : Type u} [Group G]

theorem sup_eq_of_isSemidirect [Finite G] {M K U : Subgroup G}
    (hdec : IsSemidirect M (sigmaCore M) (U ⊔ K)) :
    (sigmaCore M ⊔ U) ⊔ K = M := by
  rw [sup_assoc]; exact hdec.2.2.2.1

theorem le_normalizer_sigmaCore_sup [Finite G] {M K U : Subgroup G}
    (hdec : IsSemidirect M (sigmaCore M) (U ⊔ K)) (hdecE : IsSemidirect (U ⊔ K) U K) :
    M ≤ normalizer ((sigmaCore M ⊔ U : Subgroup G) : Set G) := by
  have h : (sigmaCore M ⊔ U) ⊔ K ≤ normalizer ((sigmaCore M ⊔ U : Subgroup G) : Set G) := by
    refine sup_le Subgroup.le_normalizer (fun g hg => ?_)
    exact CFSG.FeitThompson.mem_normalizer_sup
      (hdec.2.2.1 (hdec.2.1 (hdecE.2.1 hg))) (hdecE.2.2.1 (hdecE.2.1 hg))
  rwa [sup_eq_of_isSemidirect hdec] at h

theorem natCard_sigmaCore_sup_eq [Finite G] {M K U : Subgroup G}
    (hdec : IsSemidirect M (sigmaCore M) (U ⊔ K)) (hdecE : IsSemidirect (U ⊔ K) U K) :
    Nat.card ↥(sigmaCore M ⊔ U) = Nat.card ↥(sigmaCore M) * Nat.card ↥U := by
  have hUM : U ≤ M := le_trans hdecE.1 hdec.2.1
  have hUS : U ≤ normalizer ((sigmaCore M : Subgroup G) : Set G) := hUM.trans hdec.2.2.1
  have hSU : sigmaCore M ⊓ U = ⊥ :=
    le_bot_iff.1 ((inf_le_inf_left _ (le_sup_left : U ≤ U ⊔ K)).trans hdec.2.2.2.2.le)
  have h := CFSG.FeitThompson.natCard_mul_mul_natCard_inf (sigmaCore M) U
  rw [hSU, ← Subgroup.coe_mul_of_right_le_normalizer_left _ _ hUS] at h
  simpa using h

theorem coprime_natCard_sigmaCore_sup [Finite G] {M K U : Subgroup G}
    (hdec : IsSemidirect M (sigmaCore M) (U ⊔ K)) (hdecE : IsSemidirect (U ⊔ K) U K)
    (hU : IsHallPiOf (sigmaPrimes M ∪ kappaPrimes M)ᶜ U M)
    (hK : IsHallPiOf (kappaPrimes M) K M) :
    Nat.Coprime (Nat.card ↥(sigmaCore M ⊔ U)) (Nat.card ↥K) := by
  refine (Nat.disjoint_primeFactors Nat.card_pos.ne' Nat.card_pos.ne').1
    (Finset.disjoint_left.2 fun q hq hq' => ?_)
  have hqκ : q ∈ kappaPrimes M := hK.2.1 q hq'
  rw [natCard_sigmaCore_sup_eq hdec hdecE, Nat.primeFactors_mul Nat.card_pos.ne'
    Nat.card_pos.ne'] at hq
  rcases Finset.mem_union.1 hq with h | h
  · exact (mem_kappaPrimes_iff.1 hqκ).2.2.1
      (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q h)
  · exact hU.2.1 q h (Or.inr hqκ)

theorem inf_centralizer_sup_eq [Finite G] {M K U X : Subgroup G}
    (hdec : IsSemidirect M (sigmaCore M) (U ⊔ K)) (hdecE : IsSemidirect (U ⊔ K) U K)
    (hfree : ∀ k ∈ K, k ≠ 1 → cent1 U k = ⊥)
    (hXK : X ≤ K) (hXbot : X ≠ ⊥) :
    (sigmaCore M ⊔ U) ⊓ centralizer (X : Set G) = sigmaCore M ⊓ centralizer (X : Set G) := by
  obtain ⟨⟨x, hxX⟩, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hXbot
  have hx1' : x ≠ 1 := fun h => hx1 (Subtype.ext h)
  have hxK : x ∈ K := hXK hxX
  have hSU : sigmaCore M ⊓ U = ⊥ :=
    le_bot_iff.1 ((inf_le_inf_left _ (le_sup_left : U ≤ U ⊔ K)).trans hdec.2.2.2.2.le)
  have hUM : U ≤ M := le_trans hdecE.1 hdec.2.1
  have hUS : U ≤ normalizer ((sigmaCore M : Subgroup G) : Set G) := hUM.trans hdec.2.2.1
  have hxS : x ∈ normalizer ((sigmaCore M : Subgroup G) : Set G) :=
    hdec.2.2.1 (le_trans hdecE.2.1 hdec.2.1 hxK)
  have hxU : x ∈ normalizer (U : Set G) := hdecE.2.2.1 (hdecE.2.1 hxK)
  have hkey := CFSG.FeitThompson.inf_centralizer_singleton_sup_eq
    hSU hxS hxU hUS (hfree x hxK hx1')
  refine le_antisymm (le_inf ?_ inf_le_right) (inf_le_inf_right _ le_sup_left)
  intro y hy
  obtain ⟨hyD, hyC⟩ := Subgroup.mem_inf.1 hy
  have hmem : y ∈ (sigmaCore M ⊔ U) ⊓ centralizer ({x} : Set G) :=
    Subgroup.mem_inf.2 ⟨hyD, by
      rw [Subgroup.mem_centralizer_iff] at hyC ⊢
      intro g hg
      rw [Set.mem_singleton_iff] at hg
      subst hg
      exact hyC _ hxX⟩
  exact (Subgroup.mem_inf.1 (hkey ▸ hmem)).1

theorem normalizer_inf_eq_sup [Finite G] {M K U X : Subgroup G}
    (hsolv : Group.IsSolvable ↥M)
    (hdec : IsSemidirect M (sigmaCore M) (U ⊔ K)) (hdecE : IsSemidirect (U ⊔ K) U K)
    (hfree : ∀ k ∈ K, k ≠ 1 → cent1 U k = ⊥)
    (hcop : Nat.Coprime (Nat.card ↥(sigmaCore M ⊔ U)) (Nat.card ↥K))
    (hXK : X ≤ K) (hXbot : X ≠ ⊥) (hKX : K ≤ normalizer (X : Set G)) :
    normalizer (X : Set G) ⊓ M = (sigmaCore M ⊓ centralizer (X : Set G)) ⊔ K := by
  have := hsolv
  have hUM : U ≤ M := le_trans hdecE.1 hdec.2.1
  have hKM : K ≤ M := le_trans hdecE.2.1 hdec.2.1
  have hXM : X ≤ M := hXK.trans hKM
  have hDM : sigmaCore M ⊔ U ≤ M := sup_le (sigmaCore_le M) hUM
  have hDnormal : (((sigmaCore M ⊔ U).subgroupOf M).Normal) :=
    Subgroup.normal_subgroupOf_of_le_normalizer (le_normalizer_sigmaCore_sup hdec hdecE)
  have hDJ : (sigmaCore M ⊔ U).subgroupOf M ⊔ K.subgroupOf M = ⊤ := by
    rw [← Subgroup.subgroupOf_sup hDM hKM, sup_eq_of_isSemidirect hdec,
      Subgroup.subgroupOf_self]
  have hXJ : X.subgroupOf M ≤ K.subgroupOf M := Subgroup.comap_mono hXK
  have hcop' : Nat.Coprime (Nat.card ↥((sigmaCore M ⊔ U).subgroupOf M))
      (Nat.card ↥(X.subgroupOf M)) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hDM).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hXM).toEquiv]
    exact hcop.coprime_dvd_right (Subgroup.card_dvd_of_le hXK)
  have hform := CFSG.FeitThompson.normalizer_eq_inf_centralizer_sup_inf_normalizer
    (D := (sigmaCore M ⊔ U).subgroupOf M) (J := K.subgroupOf M) (U := X.subgroupOf M)
    hDJ hXJ hcop'
  have hACeq : (sigmaCore M ⊔ U) ⊓ centralizer (X : Set G)
      = sigmaCore M ⊓ centralizer (X : Set G) :=
    inf_centralizer_sup_eq hdec hdecE hfree hXK hXbot
  have hAM : sigmaCore M ⊓ centralizer (X : Set G) ≤ M := (inf_le_left).trans (sigmaCore_le M)
  have h1 : (sigmaCore M ⊔ U).subgroupOf M ⊓ centralizer ((X.subgroupOf M : Subgroup ↥M) : Set ↥M)
      = (sigmaCore M ⊓ centralizer (X : Set G)).subgroupOf M := by
    ext x
    have hx := mem_centralizer_subgroupOf_iff hXM x
    constructor
    · intro hmem
      obtain ⟨hxD, hxC⟩ := Subgroup.mem_inf.1 hmem
      refine (Subgroup.mem_subgroupOf).2 (hACeq ▸ ?_)
      exact Subgroup.mem_inf.2 ⟨(Subgroup.mem_subgroupOf).1 hxD, hx.1 hxC⟩
    · intro hmem
      have h : (x : G) ∈ (sigmaCore M ⊔ U) ⊓ centralizer (X : Set G) :=
        hACeq ▸ (Subgroup.mem_subgroupOf).1 hmem
      obtain ⟨hxD, hxC⟩ := Subgroup.mem_inf.1 h
      exact Subgroup.mem_inf.2 ⟨(Subgroup.mem_subgroupOf).2 hxD, hx.2 hxC⟩
  have h2 : K.subgroupOf M ⊓ normalizer ((X.subgroupOf M : Subgroup ↥M) : Set ↥M)
      = K.subgroupOf M := by
    refine inf_eq_left.2 fun x hx => ?_
    rw [mem_normalizer_subgroupOf_iff hXM]
    exact hKX ((Subgroup.mem_subgroupOf).1 hx)
  rw [h1, h2, ← Subgroup.subgroupOf_sup hAM hKM] at hform
  refine le_antisymm (fun x hx => ?_) (le_inf ?_ (sup_le hAM hKM))
  · obtain ⟨hxN, hxM⟩ := Subgroup.mem_inf.1 hx
    have h : (⟨x, hxM⟩ : ↥M) ∈ normalizer ((X.subgroupOf M : Subgroup ↥M) : Set ↥M) :=
      (mem_normalizer_subgroupOf_iff hXM ⟨x, hxM⟩).2 hxN
    rw [hform] at h
    exact (Subgroup.mem_subgroupOf).1 h
  · exact sup_le ((inf_le_right).trans (Subgroup.centralizer_le_normalizer _)) hKX

theorem mem_tau13_of_mem_kappaPrimes [Fintype G] {M : Subgroup G} {p : ℕ}
    (hamb : IsAmbient G) (hM : IsCoatom M) (hp : p ∈ kappaPrimes M) :
    p ∈ tau1Primes M ∪ tau3Primes M := by
  obtain ⟨hpp, hpM, hpσ, S, hcyc, -⟩ := mem_kappaPrimes_iff.1 hp
  exact (CFSG.FeitThompson.mem_tau_union_and_mem_kappaPrimes_iff_of_isCyclic_sylow
    hamb.odd_natCard hamb.isSimpleGroup hamb.not_isMulCommutative hamb.forall_isSolvable hM hpp
    hpM hpσ ⟨S, hcyc⟩).1

theorem le_sigmaCore_of_natCard_prime [Finite G] {T X : Subgroup G} {p : ℕ}
    (hHall : CFSG.FeitThompson.IsHallPiSubgroupOf
      (sigmaPrimes T) (sigmaCore T) T)
    (hXT : X ≤ T) (hXp : Nat.card ↥X = p) (hp : p.Prime) (hpT : p ∈ sigmaPrimes T) :
    X ≤ sigmaCore T := by
  refine le_sigmaCore_of_isPiSubgroup hHall hXT (isPiSubgroup_iff.2 fun q hq => ?_)
  rw [hXp, hp.primeFactors, Finset.mem_singleton] at hq
  exact hq ▸ hpT

theorem FNI_kappa_normalizer_centralizer_structure
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_full_central_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FNI_tau13_nonsigma_normalizer_reflected_plane.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_kappa_normalizer_centralizer_structure.{u} := by
  intro G _ _ M K A Z hsetup
  obtain ⟨hKbot, U, E₁, hUab, hUhall, hdec, hdecE, hE₁bot, hE₁hall, hE₁K,
    hnormX, hcentX, hcentK, hfree⟩ := h₃ G hsetup.ambient M K hsetup.isCoatom
      hsetup.kappa_nonempty hsetup.isHall_K
  have hamb := hsetup.ambient
  have hG02 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hamb.odd_natCard, hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.forall_isSolvable⟩
  have hsolv : Group.IsSolvable ↥M := hamb.forall_isSolvable M hsetup.isCoatom.1
  have hcop := coprime_natCard_sigmaCore_sup hdec hdecE hUhall hsetup.isHall_K
  have hKM : K ≤ M := le_trans hdecE.2.1 hdec.2.1
  have hAeq : A = sigmaCore M ⊓ centralizer (K : Set G) := hsetup.A_eq
  have hgen : ∀ X : Subgroup G, X ≤ K → X ≠ ⊥ → K ≤ normalizer (X : Set G) →
      normalizer (X : Set G) ⊓ M = A ⊔ K := by
    intro X hXK hXbot hKX
    rw [normalizer_inf_eq_sup hsolv hdec hdecE hfree hcop hXK hXbot hKX, hAeq]
    congr 1
    exact hcentX X hXK hXbot
  have hKK : normalizer (K : Set G) ⊓ M = A ⊔ K :=
    hgen K le_rfl hKbot Subgroup.le_normalizer
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · exact le_inf Subgroup.le_normalizer hKM
  · rw [hKK]; exact le_sup_left
  · rw [hKK, sup_comm]
  ·
    rw [hAeq]
    have h1 : K ⊓ (sigmaCore M ⊓ centralizer (K : Set G)) ≤ K ⊓ sigmaCore M :=
      inf_le_inf_left _ inf_le_left
    refine le_bot_iff.1 (h1.trans ?_)
    rw [inf_comm]
    exact ((inf_le_inf_left _ (le_sup_right : K ≤ U ⊔ K)).trans hdec.2.2.2.2.le)
  ·
    have hAC : A ≤ centralizer (K : Set G) := hAeq ▸ inf_le_right
    have hc : ⁅A, K⁆ = ⊥ := Subgroup.commutator_eq_bot_iff_le_centralizer.2 hAC
    rw [Subgroup.commutator_comm]
    exact hc
  · intro X hXK hXbot hKX
    rw [hgen X hXK hXbot hKX, hKK]
  · intro X hXK hXp
    have hpp : (Nat.card ↥X).Prime := hXp
    have hXbot : X ≠ ⊥ := by
      intro h
      rw [h] at hXp
      simp only [Subgroup.card_bot] at hXp
      exact Nat.not_prime_one hXp
    refine ⟨hnormX X hXK hXp, by rw [hgen X hXK hXbot (hnormX X hXK hXp), hKK], ?_⟩
    intro T hT hNT
    have hpK : Nat.card ↥X ∣ Nat.card ↥K := Subgroup.card_dvd_of_le hXK
    have hpκ : Nat.card ↥X ∈ kappaPrimes M :=
      hsetup.isHall_K.2.1 _ (Nat.mem_primeFactors.2 ⟨hpp, hpK, Nat.card_pos.ne'⟩)
    have hp13 := mem_tau13_of_mem_kappaPrimes hamb hsetup.isCoatom hpκ
    have hsc : CFSG.FeitThompson.Prep05.IsSigmaComplement M (U ⊔ K) :=
      ⟨hsetup.isCoatom, ⟨hdec.2.2.2.1, hdec.2.2.1, disjoint_iff.2 hdec.2.2.2.2⟩⟩
    have hXE : X ≤ U ⊔ K := hXK.trans le_sup_right
    have hCX : CFSG.FeitThompson.Prep05.centralizerIn
        (sigmaCore M) X ≠ ⊥ := by
      rw [CFSG.FeitThompson.Prep05.centralizerIn_eq]
      have hx := hcentX X hXK hXbot
      intro h
      exact hcentK (by rw [← hx]; exact h)
    have hpT : Nat.card ↥X ∈ sigmaPrimes T :=
      FNI_tau13_nonregular_line_normalizer_sigma h₁ h₂ h₄ h₅ h₆ h₇ h₈ h₉ G
        ⟨hamb.odd_natCard, hamb.isSimpleGroup, hamb.not_isMulCommutative,
          hamb.forall_isSolvable⟩ M (U ⊔ K) hsc _ hp13 X hXE rfl hCX T hT hNT
    exact le_sigmaCore_of_natCard_prime (h₁ G hG02 T hT).1
      (le_trans Subgroup.le_normalizer hNT) rfl hpp hpT

end

end CFSG.FeitThompson.Proofs
