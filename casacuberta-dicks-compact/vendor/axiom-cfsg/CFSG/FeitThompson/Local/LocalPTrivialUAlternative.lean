/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/LocalPTrivialUAlternative.lean`.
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
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TISubsetWithItsExactNormalizer
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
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
import CFSG.FeitThompson.Local.LocalTypeIAlternative
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.OddCoprimeCyclicAutPrimeCube
import CFSG.FeitThompson.Local.OverlapKappaExceptionalPrimeCube
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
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
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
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
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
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
public import Mathlib

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup _root_.CFSG.FeitThompson

namespace LocalPTrivialU

variable {G : Type*} [Group G]

theorem eq_bot_of_isHallPiSubgroup_subgroupOf_empty [Finite G] {A E : Subgroup G} (hle : A ≤ E)
    (h : IsHallPiSubgroup (∅ : Set ℕ) (A.subgroupOf E)) : A = ⊥ := by
  have hcard : Nat.card ↥(A.subgroupOf E) = Nat.card ↥A :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv
  have hpf : (Nat.card ↥A).primeFactors = ∅ := by
    ext q
    simp only [Finset.notMem_empty, iff_false]
    intro hq
    exact isPiSubgroup_iff.1 h.isPiSubgroup q (by rw [hcard]; exact hq)
  rcases Nat.primeFactors_eq_empty.1 hpf with h0 | h1
  · exact absurd h0 Nat.card_pos.ne'
  · exact Subgroup.card_eq_one.1 h1

theorem injective_conjOnNormalized_of_faithful {K P : Subgroup G}
    (hKnP : K ≤ normalizer (P : Set G)) (hfaith : ∀ k ∈ K, (∀ x ∈ P, k⁻¹ * x * k = x) → k = 1) :
    Function.Injective (conjOnNormalized P hKnP) := by
  rw [injective_iff_map_eq_one]
  intro b hb
  have hb1 : (b : G) = 1 := by
    refine hfaith (b : G) b.2 fun x hx => ?_
    have h1 := congrArg (fun (f : MulAut ↥P) => ((f ⟨x, hx⟩ : ↥P) : G)) hb
    have h2 : (b : G) * x * (b : G)⁻¹ = x := by
      simpa [conjOnNormalized_apply_coe] using h1
    have hc : (b : G) * x = x * (b : G) := mul_inv_eq_iff_eq_mul.mp h2
    rw [mul_assoc, ← hc, inv_mul_cancel_left]
  exact Subtype.ext (by simpa using hb1)

end LocalPTrivialU

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson.LocalPTrivialU
  CFSG.FeitThompson

universe u

theorem FBG_local_p_trivial_U_alternative
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_abelian_fitting_overlap_rank_two.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_local_nilpotent_hall_core.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_nonabelian_fitting_overlap_central_lines.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FBG_nonabelian_fitting_overlap_maximal_plane.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FBG_overlap_kappa_fixed_line_order_position.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_local_p_trivial_U_alternative.{u} := by
  intro G _ _ hG M K U hsetup hK hU hHS
  obtain ⟨⟨hHbot, -, -, -, -, -, -⟩, -⟩ := h₂ G hG M K U hsetup
  by_cases hTI : IsTIWithNormalizer (sharp (hallCoreIn M)) M
  · exact Or.inl hTI
  have hg : ∃ g : G, g ∉ M ∧
      ¬ Disjoint (sharp (hallCoreIn M)) (MulAut.conj g '' sharp (hallCoreIn M)) := by
    by_contra hc
    refine hTI ⟨sharp_nonempty_iff.2 hHbot.ne', one_notMem_sharp _,
      normalizer_sharp_hallCoreIn_eq hG hsetup.isCoatom hHbot.ne', fun g hgM => ?_⟩
    by_contra hdis
    exact hc ⟨g, hgM, hdis⟩
  obtain ⟨g, hgM, hd⟩ := hg
  obtain ⟨X, hX⟩ := exists_isFittingOverlapSetup_of_not_disjoint hsetup.isCoatom hgM hd
  have hnabH : ¬ IsMulCommutative ↥(hallCoreIn M) := by
    intro habel
    have hκ := (h₁ G hG M X g⁻¹ hX habel).2
    exact hK (eq_bot_of_isHallPiSubgroup_subgroupOf_empty hsetup.le_M_K (hκ ▸ hsetup.hall_K))
  obtain ⟨hXprime, hcyc, -⟩ := h₃ G hG M X g⁻¹ hX hnabH
  have _fin : Fintype G := Fintype.ofFinite G
  have hG2 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hsemi : FreeCore.IsInternalSemidirectProduct M (hallCoreIn M) K := by
    have h := hsetup.semidirect_M
    rw [hU, bot_sup_eq] at h
    rw [hHS]
    exact h
  have hXeq : X = CFSG.FeitThompson.fittingIn M ⊓ conjSubgroup (CFSG.FeitThompson.fittingIn M) g⁻¹ := by
    rw [CFSG.FeitThompson.fittingIn_eq_mixedFitting]; exact hX.eq
  have hKhall : IsHallPiSubgroupOf (kappaPrimes M) K M := ⟨hsetup.le_M_K, hsetup.hall_K⟩
  have hginv : g⁻¹ ∉ M := fun hc => hgM (by simpa using M.inv_mem hc)
  set p : ℕ := Nat.card ↥X with hpdef
  set P : Subgroup G := _root_.CFSG.FeitThompson.pCoreIn p (hallCoreIn M) with hPdef
  have hPbridge : P = CFSG.FeitThompson.pCoreIn p (hallCoreIn M) :=
    rfl
  obtain ⟨-, hKcyc, hKstarCard, hKstarLeP, halt⟩ :=
    h₅ G hG2 M hsetup.isCoatom g⁻¹ hginv X hXeq hX.ne_bot
      (hallCoreIn M) rfl hnabH K hK hKhall hHS hsemi p rfl P hPbridge _ rfl _ rfl
  have hpdvdP : p ∣ Nat.card ↥P := by
    have h := Subgroup.card_dvd_of_le hKstarLeP
    rwa [hKstarCard] at h
  have hpmemH : p ∈ (Nat.card ↥(hallCoreIn M)).primeFactors :=
    Nat.mem_primeFactors.2 ⟨hXprime,
      hpdvdP.trans (Subgroup.card_dvd_of_le
        (_root_.CFSG.FeitThompson.pCoreIn_le p (hallCoreIn M))),
      Nat.card_pos.ne'⟩
  rcases halt with hall | ⟨hCZ, hKnd⟩
  ·
    exact Or.inr (Or.inl ⟨p, hpmemH, hcyc, hall _ hpmemH⟩)
  obtain ⟨-, hpodd, -, -, -, hPcard, hPexp, hfaith, hcop, hKfix⟩ :=
    FBG_overlap_kappa_exceptional_prime_cube h₄ h₅ h₆ h₇ G hG2 M hsetup.isCoatom g⁻¹ hginv X hXeq
      hX.ne_bot (hallCoreIn M) rfl hnabH K hK hKhall hHS hsemi p rfl P hPbridge _ rfl hCZ hKnd
  have hpmemX : p ∈ (Nat.card ↥X).primeFactors :=
    Nat.mem_primeFactors.2 ⟨hXprime, dvd_rfl, hXprime.pos.ne'⟩
  obtain ⟨hPnab, -⟩ := h₄ G hG M X g⁻¹ hX hnabH p hpmemX X le_rfl rfl
  have hKnH : K ≤ normalizer ((hallCoreIn M : Subgroup G) : Set G) :=
    hsetup.le_M_K.trans hsemi.le_normalizer
  have hKnP : K ≤ normalizer (P : Set G) :=
    _root_.CFSG.FeitThompson.le_normalizer_pCoreIn p hKnH
  set ρ : ↥K →* MulAut ↥P := conjOnNormalized P hKnP with hρdef
  have hρinj : Function.Injective ρ := injective_conjOnNormalized_of_faithful hKnP hfaith
  have hAcard : Nat.card ↥ρ.range = Nat.card ↥K := by
    rw [ρ.range_eq_map, Subgroup.card_map_of_injective (f := ρ) hρinj, Subgroup.card_top]
  have hAcyc : IsCyclic ↥ρ.range :=
    isCyclic_of_surjective (hH := hKcyc) ρ.rangeRestrict ρ.rangeRestrict_surjective
  have hAodd : Odd (Nat.card ↥ρ.range) := by
    rw [hAcard]
    exact Odd.of_dvd_nat hG.odd_natCard (Subgroup.card_subgroup_dvd_card K)
  have hAfix : ∀ a ∈ ρ.range, ∀ z ∈ center ↥P, (a : MulAut ↥P) z = z := by
    intro a ha z hz
    obtain ⟨k, rfl⟩ := ha
    have hzc : (z : G) ∈ P ⊓ centralizer (P : Set G) := by
      refine Subgroup.mem_inf.2 ⟨z.2, Subgroup.mem_centralizer_iff.2 fun y hy => ?_⟩
      have h := Subgroup.mem_center_iff.1 hz ⟨y, hy⟩
      exact congrArg (fun w : ↥P => (w : G)) h
    have hcomm := hKfix (k : G) k.2 (z : G) hzc
    apply Subtype.ext
    rw [hρdef, conjOnNormalized_apply_coe]
    have hzk : (k : G) * (z : G) = (z : G) * (k : G) := by
      calc (k : G) * (z : G) = (k : G) * ((k : G)⁻¹ * (z : G) * (k : G)) := by rw [hcomm]
        _ = (z : G) * (k : G) := by group
    rw [hzk, mul_inv_cancel_right]
  have hdvd := natCard_dvd_sub_one_or_natCard_dvd_add_one_of_cyclic_odd_coprime
    (p := p) (P := ↥P) hXprime hpodd hPcard hPnab
    (fun x => Subtype.ext (by simpa using hPexp (x : G) x.2))
    hAcyc hAodd (by rw [hAcard]; exact hcop) hAfix
  rw [hAcard] at hdvd
  rcases hdvd with h | h
  · exact absurd h hKnd
  exact Or.inr (Or.inr ⟨p, hpmemH, hcyc, hPcard, h⟩)

end

end CFSG.FeitThompson.Proofs
