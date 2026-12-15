/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/FittingOverlapPrimeCentralizerSmall.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.MaximumElementaryAbelianPrimeRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NilpotenceEquivalentDefinitions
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
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonTIFittingNilpotentCoreBetaExclusion
import CFSG.FeitThompson.Local.OutsideSigmaSylowCentralPrimeElement
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.RankThreeUniquenessMaximalOvergroup
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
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

open _root_.Subgroup Pointwise _root_.CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] [Finite G] {M X L : Subgroup G} {g : G} {p : ℕ}

theorem exists_isSylowProduct (Z : Subgroup G) (π : Set ℕ) :
    ∃ Y : Subgroup G, IsSylowProduct Y Z π := by
  classical
  have hQ : ∀ q : ℕ, ∃ Q : Subgroup G, IsSylowSubgroupIn Q Z q := by
    intro q
    by_cases hq : q.Prime
    · have := Fact.mk hq
      obtain ⟨S⟩ : Nonempty (Sylow q ↥Z) := inferInstance
      refine ⟨(S : Subgroup ↥Z).map Z.subtype, Subgroup.map_subtype_le _, ?_⟩
      rw [Subgroup.card_map_of_injective Z.subtype_injective, S.card_eq_multiplicity]
    · refine ⟨⊥, bot_le, ?_⟩
      rw [Nat.factorization_eq_zero_of_not_prime _ hq]
      simp
  choose Q hQ using hQ
  exact ⟨_, Q, fun q _ _ => hQ q, rfl⟩

theorem isNilpotent_sigmaCore_and_hallCoreIn_eq_and_le
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsFBGAmbient G) (hsetup : IsFittingOverlapSetup M X g) :
    Group.IsNilpotent ↥(sigmaCore M) ∧ hallCoreIn M = sigmaCore M ∧ X ≤ sigmaCore M := by
  obtain ⟨Y, hY⟩ := exists_isSylowProduct (mixedFitting M) {q : ℕ | q.Prime ∧ q ∉ sigmaPrimes M}
  obtain ⟨hnil, hHS, hXS, -⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FBG_nonti_fitting_nilpotent_core_and_beta_exclusion h₁ h₂ h₃ h₅
      G hG M X g hsetup Y hY
  exact ⟨hnil, hHS, hXS⟩

omit [Finite G] in
theorem le_centralizer_self_of_natCard_eq_prime (hp : p.Prime) (hL : Nat.card ↥L = p) :
    L ≤ centralizer (L : Set G) := by
  have := Fact.mk hp
  have hcomm : IsMulCommutative ↥L := (isCyclic_of_prime_card hL).isMulCommutative
  intro x hx
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  exact congrArg Subtype.val (mul_comm' (⟨y, hy⟩ : ↥L) ⟨x, hx⟩)

omit [Finite G] in
theorem centralizerWithin_ne_bot_of_le (hp : p.Prime) (hL : Nat.card ↥L = p)
    (hLH : L ≤ hallCoreIn M) : centralizerWithin (hallCoreIn M) L ≠ ⊥ := by
  have hLC : L ≤ centralizerWithin (hallCoreIn M) L :=
    le_inf hLH (le_centralizer_self_of_natCard_eq_prime hp hL)
  intro hbot
  have hLbot : L = ⊥ := le_bot_iff.1 (hbot ▸ hLC)
  rw [hLbot, Subgroup.card_bot] at hL
  exact hp.one_lt.ne' hL.symm

theorem not_centralizer_le_of_isFittingOverlapSetup (hG : IsFBGAmbient G)
    (hsetup : IsFittingOverlapSetup M X g) (hp : p.Prime) (hLX : L ≤ X)
    (hLcard : Nat.card ↥L = p) (hXS : X ≤ sigmaCore M) :
    ¬ (centralizer (L : Set G) : Subgroup G) ≤ M := by
  have := hG.isSimpleGroup
  intro hCM
  have hLp : IsPGroup p ↥L := IsPGroup.of_card (n := 1) (by simpa using hLcard)
  have hpσ : p ∈ sigmaPrimes M :=
    isPiSubgroup_iff.1 ((isPiSubgroup_sigmaCore M).of_le (hLX.trans hXS)) p
      (Nat.mem_primeFactors.2 ⟨hp, hLcard ▸ dvd_rfl, by rw [hLcard]; exact hp.pos.ne'⟩)
  have hLM : L ≤ MulAut.conj (1 : G) • M := by
    simpa using (hLX.trans hXS).trans (sigmaCore_le M)
  have hLMg : L ≤ MulAut.conj g⁻¹ • M := by
    have hXc : X ≤ conjSubgroup (mixedFitting M) g := hsetup.eq ▸ inf_le_right
    refine (hLX.trans hXc).trans ?_
    rw [conjSubgroup_eq, conj_smul_eq_map_conj]
    exact Subgroup.map_mono (mixedFitting_le M)
  obtain ⟨c, hc, hconj⟩ := exists_mem_centralizer_conj_smul_of_mem_sigmaPrimes
    hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hsetup.isCoatom hpσ hLp hLM hLMg
  have hcfix : MulAut.conj c • M = M :=
    mem_normalizer_iff_conj_smul_eq.1 (M.le_normalizer (hCM hc))
  have hgM : MulAut.conj g⁻¹ • M = M := by
    rw [← hconj]
    simpa using hcfix
  refine hsetup.notMem ?_
  have hg' : g ∈ normalizer (M : Set G) := by
    simpa using (normalizer (M : Set G)).inv_mem (mem_normalizer_iff_conj_smul_eq.2 hgM)
  rwa [normalizer_coe_eq_of_isCoatom hG.not_isMulCommutative hsetup.isCoatom] at hg'

theorem not_exists_isUniqueMaximalOvergroup_of_not_centralizer_le
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    {C : Subgroup G} (hM : IsCoatom M) (hCM : C ≤ M) (hCL : C ≤ centralizer (L : Set G))
    (hCG : ¬ (centralizer (L : Set G) : Subgroup G) ≤ M) (hLne : L ≠ ⊥) :
    ¬ ∃ N : Subgroup G, IsUniqueMaximalOvergroup C N := by
  rintro ⟨N, hN⟩
  have hNM : M = N := hN.eq_of_isCoatom hM hCM
  obtain ⟨y, hyL⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hLne
  have hy1 : (y : G) ≠ 1 := fun h => hyL (Subtype.ext h)
  have hCyt : (centralizer (L : Set G) : Subgroup G) ≠ ⊤ := by
    intro htop
    have : (centralizer ({(y : G)} : Set G) : Subgroup G) = ⊤ :=
      top_le_iff.1 (htop ▸ Subgroup.centralizer_le (by simp))
    exact absurd this (centralizer_singleton_lt_top hna hy1).ne
  exact hCG (hNM ▸ hN.le_of_ne_top hCL hCyt)

theorem isMulCommutative_of_isNilpotent_of_forall_natCard_eq (A : Type*) [Group A] [Finite A]
    [Group.IsNilpotent A]
    (h : ∀ q : ℕ, q.Prime → ∀ Q : Subgroup A, Nat.card ↥Q = q ^ (Nat.card A).factorization q →
      IsMulCommutative ↥Q) : IsMulCommutative A := by
  obtain ⟨P, -, hcard, ⟨e⟩⟩ := exists_mulEquiv_pi_normal_sylow A
  have hab : ∀ q : (Nat.card A).primeFactors, ∀ a b : ↥(P q), a * b = b * a := by
    intro q a b
    have := h q (Nat.prime_of_mem_primeFactors q.2) (P q) (hcard q)
    exact mul_comm' a b
  refine IsMulCommutative.of_comm fun x y => ?_
  have hpi : e.symm x * e.symm y = e.symm y * e.symm x := funext fun q => hab q _ _
  calc x * y = e (e.symm x * e.symm y) := by rw [map_mul, e.apply_symm_apply, e.apply_symm_apply]
    _ = e (e.symm y * e.symm x) := by rw [hpi]
    _ = y * x := by rw [map_mul, e.apply_symm_apply, e.apply_symm_apply]

theorem isMulCommutative_of_not_exists_isUniqueMaximalOvergroup
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (hGm : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G)
    {C : Subgroup G} (hCnil : Group.IsNilpotent ↥C) (hCtop : C ≠ ⊤)
    (hC : ¬ ∃ N : Subgroup G, IsUniqueMaximalOvergroup C N) : IsMulCommutative ↥C := by
  have := hCnil
  refine isMulCommutative_of_isNilpotent_of_forall_natCard_eq ↥C fun q hq Q hQcard => ?_
  set Q' : Subgroup G := Q.map C.subtype with hQ'
  have hQQ' : IsMulCommutative ↥Q' ↔ IsMulCommutative ↥Q :=
    ⟨fun _ => ⟨⟨fun a b => (Subgroup.equivMapOfInjective Q C.subtype
        C.subtype_injective).injective (by rw [map_mul, map_mul, mul_comm'])⟩⟩,
     fun _ => ⟨⟨fun a b => (Subgroup.equivMapOfInjective Q C.subtype
        C.subtype_injective).symm.injective (by rw [map_mul, map_mul, mul_comm'])⟩⟩⟩
  rw [← hQQ']
  by_contra hab
  have hQ'card : Nat.card ↥Q' = q ^ (Nat.card ↥C).factorization q := by
    rw [hQ', Subgroup.card_map_of_injective C.subtype_injective, hQcard]
  have ha : 1 ≤ (Nat.card ↥C).factorization q := by
    rcases Nat.eq_zero_or_pos ((Nat.card ↥C).factorization q) with h0 | h
    · rw [h0, pow_zero] at hQ'card
      exact absurd (Subgroup.eq_bot_of_card_eq _ hQ'card ▸
        (inferInstance : IsMulCommutative ↥(⊥ : Subgroup G))) hab
    · exact h
  obtain ⟨N, ⟨hN, hQN⟩, huniq⟩ := h₄ G hGm q _ Q' hq ha hQ'card hab
  exact hC ⟨N, (⟨hN, hQN, fun N' hN' hQN' => huniq N' ⟨hN', hQN'⟩⟩ :
    IsUniqueMaximalOvergroup Q' N).mono (Subgroup.map_subtype_le _) hCtop⟩

theorem centralizerWithin_hallCoreIn_properties_of_isFittingOverlapSetup
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsFBGAmbient G) (hsetup : IsFittingOverlapSetup M X g) (hp : p.Prime) (hLX : L ≤ X)
    (hLcard : Nat.card ↥L = p) :
    centralizerWithin (hallCoreIn M) L ≠ ⊥ ∧
      IsMulCommutative ↥(centralizerWithin (hallCoreIn M) L) ∧
      maxElementaryAbelianPRank ↥(centralizerWithin (hallCoreIn M) L) ≤ 2 ∧
      (¬ ∃ N : Subgroup G, IsUniqueMaximalOvergroup (centralizerWithin (hallCoreIn M) L) N) ∧
      ¬ (centralizer (L : Set G) : Subgroup G) ≤ M := by
  have := hG.isSimpleGroup
  obtain ⟨hSnil, hHS, hXS⟩ :=
    isNilpotent_sigmaCore_and_hallCoreIn_eq_and_le h₁ h₂ h₃ h₅ hG hsetup
  have hLH : L ≤ hallCoreIn M := by rw [hHS]; exact hLX.trans hXS
  set C : Subgroup G := centralizerWithin (hallCoreIn M) L with hC
  have hCM : C ≤ M := (centralizerWithin_le _ _).trans (hallCoreIn_le M)
  have hCL : C ≤ centralizer (L : Set G) := inf_le_right
  have hCtop : C ≠ ⊤ := fun h => hsetup.isCoatom.1 (top_le_iff.1 (h ▸ hCM))
  have hCS : C ≤ sigmaCore M := by rw [hC, ← hHS]; exact centralizerWithin_le _ _
  have hCnil : Group.IsNilpotent ↥C := isNilpotent_of_le_of_isNilpotent hCS hSnil
  have hLne : L ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hLcard
    exact hp.one_lt.ne' hLcard.symm
  have hne : C ≠ ⊥ := centralizerWithin_ne_bot_of_le hp hLcard hLH
  have hCG : ¬ (centralizer (L : Set G) : Subgroup G) ≤ M :=
    not_centralizer_le_of_isFittingOverlapSetup hG hsetup hp hLX hLcard hXS
  have hnu : ¬ ∃ N : Subgroup G, IsUniqueMaximalOvergroup C N :=
    not_exists_isUniqueMaximalOvergroup_of_not_centralizer_le hG.not_isMulCommutative
      hsetup.isCoatom hCM hCL hCG hLne
  have hGm : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hab : IsMulCommutative ↥C :=
    isMulCommutative_of_not_exists_isUniqueMaximalOvergroup h₄ hGm hCnil hCtop hnu
  have hrank : maxElementaryAbelianPRank ↥C ≤ 2 := by
    by_contra hr
    exact hnu (exists_isUniqueMaximalOvergroup_of_three_le_maxElementaryAbelianPRank
      hG.not_isMulCommutative hG.odd_natCard hG.isSolvable hCtop (by omega))
  exact ⟨hne, hab, hrank, hnu, hCG⟩

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson

universe u

theorem FBG_fitting_overlap_prime_centralizer_small
    (h₁ : Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₅ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_fitting_overlap_prime_centralizer_small.{u} :=
  fun _ _ _ hG _ _ _ hsetup _ hp _ hLX hLcard =>
    centralizerWithin_hallCoreIn_properties_of_isFittingOverlapSetup h₁ h₂ h₃ h₄ h₅ hG hsetup hp
      hLX hLcard

end

end CFSG.FeitThompson.Proofs
