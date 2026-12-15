/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/ResidualPartnerNilpotentNonabelianSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedCoreFittingEnvelope
import CFSG.FeitThompson.Local.CommonSylowNormalizerBetaFactor
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FittingEqualsChiefActionKernel
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOfComplementaryPrimeCore
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaDerivedComplement
import CFSG.FeitThompson.Local.KappaNontrivialComplementStructure
import CFSG.FeitThompson.Local.KappaPositiveMultipleCoreTrivialResidual
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
import CFSG.FeitThompson.Local.MaximalSubgroupTypeDichotomy
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSylowNormalizerDerivedTransfer
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ResidualNormalizerSingleRankTwoPrime
import CFSG.FeitThompson.Local.SharedSigmaSylowSetup
import CFSG.FeitThompson.Local.SigmaCoreComplementFixedInDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
import CFSG.FeitThompson.Local.TauTwoAbelianSylowPropagation
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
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
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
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
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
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
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G] [Finite G] {q : ℕ}

theorem commutator_inf_eq_bot_of_isMulCommutative_of_normal_sylow {X : Type*} [Group X] [Finite X]
    [Group.IsNilpotent X] (hq : q.Prime) {Q : Subgroup X} [Q.Normal]
    (hQcard : Nat.card ↥Q = q ^ (Nat.card X).factorization q) (hQab : IsMulCommutative ↥Q) :
    _root_.commutator X ⊓ Q = ⊥ := by
  have _i : Fact q.Prime := ⟨hq⟩
  have hQp : IsPGroup q ↥Q := IsPGroup.of_card hQcard
  have hcore : pCore q X ≤ Q :=
    le_of_isPGroup_of_normal_of_natCard_eq hq hQcard (isPGroup_pCore hq X)
  have hAn := pCore_normal q X
  have hBn := pComplCore_normal q X
  have hinf : pComplCore q X ⊓ pCore q X = ⊥ := inf_pComplCore_eq_bot (isPGroup_pCore hq X)
  have hAab : IsMulCommutative ↥(pCore q X) := isMulCommutative_of_le hcore
  have hcomm : ∀ a ∈ pCore q X, ∀ b ∈ pComplCore q X, Commute a b := fun a ha b hb =>
    (Subgroup.commute_of_normal_of_disjoint _ _ hBn hAn (disjoint_iff.2 hinf) b a hb ha).symm
  have hAA : ⁅pCore q X, pCore q X⁆ = ⊥ := by
    rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
    intro x hx
    exact Subgroup.mem_centralizer_iff.2 fun y hy =>
      congrArg Subtype.val (hAab.is_comm.comm (⟨y, hy⟩ : ↥(pCore q X)) ⟨x, hx⟩)
  have hle : _root_.commutator X ≤ pComplCore q X := by
    refine le_trans (commutator_le_sup_commutator_commutator
      (pCore_sup_pComplCore_eq_top hq X) hcomm) ?_
    rw [hAA, bot_sup_eq]
    exact Subgroup.commutator_le_self _
  have hQinf : pComplCore q X ⊓ Q = ⊥ := inf_pComplCore_eq_bot hQp
  exact le_bot_iff.1 (hQinf ▸ le_inf (inf_le_left.trans hle) inf_le_right)

omit [Finite G] in
theorem map_subtype_commutator (S : Subgroup G) :
    (_root_.commutator ↥S).map S.subtype = ⁅S, S⁆ := by
  rw [commutator_def, Subgroup.map_commutator]
  congr 1 <;> rw [← MonoidHom.range_eq_map, Subgroup.range_subtype]

theorem inf_commutator_eq_bot_of_isMulCommutative (hq : q.Prime) {S Q : Subgroup G}
    (hnil : Group.IsNilpotent ↥S) (hQS : Q ≤ S) (hnorm : S ≤ normalizer (Q : Set G))
    (hQcard : Nat.card ↥Q = q ^ (Nat.card ↥S).factorization q)
    (hQab : IsMulCommutative ↥Q) : ⁅S, S⁆ ⊓ Q = ⊥ := by
  have _n := hnil
  have _hN : (Q.subgroupOf S).Normal := Subgroup.normal_subgroupOf_of_le_normalizer hnorm
  have hcard : Nat.card ↥(Q.subgroupOf S) = q ^ (Nat.card ↥S).factorization q := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hQS).toEquiv, hQcard]
  have hab : IsMulCommutative ↥(Q.subgroupOf S) :=
    have e := subgroupOfEquivOfLe hQS
    ⟨⟨fun a b => e.injective (by rw [map_mul, map_mul]; exact hQab.is_comm.comm _ _)⟩⟩
  have hkey := commutator_inf_eq_bot_of_isMulCommutative_of_normal_sylow hq hcard hab
  have hmap : ((_root_.commutator ↥S) ⊓ Q.subgroupOf S).map S.subtype = ⊥ := by
    rw [hkey, Subgroup.map_bot]
  rwa [Subgroup.map_inf _ _ _ S.subtype_injective, map_subtype_commutator,
    Subgroup.map_subgroupOf_eq_of_le hQS] at hmap

theorem partner_structure_of_kappa_residual
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_position.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_residual_rank_two_plane_partner_fitting.{u})
    (hG : Prep08.IsMinimalSimpleOddOrder G)
    {M K U A Mstar R H : Subgroup G} {r : ℕ}
    (hsetup : Prep08.IsKappaResidualSetup M K U A Mstar R H r)
    (hne : (tauTwoPrimes H).Nonempty) :
    Group.IsNilpotent ↥(sigmaCore Mstar) ∧
      FreeCore.IsInternalSemidirectProduct Mstar (sigmaCore Mstar) A ∧
      ⁅Mstar, Mstar⁆ = sigmaCore Mstar ∧
      IsHallPiSubgroupOf (sigmaPrimes Mstar) (sigmaCore Mstar) Mstar ∧
      Nat.card ↥K ∈ sigmaPrimes Mstar ∧
      ((pCoreOf (Nat.card ↥K) Mstar).subgroupOf Mstar).Normal ∧
      Nat.card ↥(pCoreOf (Nat.card ↥K) Mstar)
        = Nat.card ↥K ^ (Nat.card ↥Mstar).factorization (Nat.card ↥K) ∧
      K ≤ sigmaCore Mstar ∧ K ≤ ⁅sigmaCore Mstar, sigmaCore Mstar⁆ := by
  have _f : Fintype G := Fintype.ofFinite G
  have hsimple := hG.isSimpleGroup
  have hamb7 : IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hamb2 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  set q := Nat.card ↥K with hqdef
  have hq : q.Prime := (h₆ G hG M K U A Mstar R H r hsetup).1
  have _i : Fact q.Prime := ⟨hq⟩
  obtain ⟨-, -, -, hβ⟩ :=
    FTS_residual_normalizer_single_rank_two_prime h₅ h₆ h₉ G hG M K U A Mstar R H r hsetup hne
  have hkappa : Prep03.IsKappaSetup G M K A (K ⊔ A) :=
    { ambient := ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative,
        hG.isSolvable_of_ne_top⟩
      isCoatom := hsetup.isCoatom_M
      kappa_nonempty := hsetup.kappa_nonempty
      isHall_K := by
        obtain ⟨hKM, hHall⟩ := hsetup.isHall_K
        rw [isHallPiSubgroup_iff] at hHall
        refine ⟨hKM, fun s hs => hHall.1 s ?_, fun s hs => hHall.2 s hs⟩
        rwa [Nat.card_congr (subgroupOfEquivOfLe hKM).toEquiv]
      A_eq := hsetup.A_eq
      Z_eq := rfl }
  obtain ⟨Mstar', -, huniq, -, hAne, hAhall', hCA, -⟩ := h₃ G M K A (K ⊔ A) hkappa
  have hMstar : Mstar' = Mstar :=
    (huniq Mstar hsetup.isCoatom_Mstar hsetup.exists_prime_order_le_K).symm
  rw [hMstar] at hAhall' hCA
  have hAhall : IsHallPiSubgroupOf (kappaPrimes Mstar) A Mstar :=
    isHallPiSubgroupOf_of_isHallPiOf hAhall' (fun _ _ => Iff.rfl)
  have hKS : K ≤ sigmaCore Mstar := by rw [← hCA]; exact inf_le_left
  have hqσ : q ∈ sigmaPrimes Mstar :=
    mem_sigmaPrimes_of_prime_dvd_natCard_sigmaCore hq (hqdef ▸ Subgroup.card_dvd_of_le hKS)
  have hσβ : sigmaPrimes Mstar ≠ betaPrimes ↥Mstar := fun h => hβ (h ▸ hqσ)
  have hκ : (kappaPrimes Mstar).Nonempty :=
    kappaPrimes_nonempty_of_ne_bot hAhall.1 hAhall.2 hAne
  have hsemi : FreeCore.IsInternalSemidirectProduct Mstar (sigmaCore Mstar) A :=
    isInternalSemidirectProduct_sigmaCore_of_sigmaPrimes_ne_betaPrimes
      (FBG_kappa_nontrivial_complement_structure h₂ h₄ h₅ h₇ h₈) h₄ hG.odd_natCard
      hG.isSimpleGroup hG.not_isMulCommutative hG.isSolvable_of_ne_top hsetup.isCoatom_Mstar
      hκ hσβ hAhall
  have hkappa2 : Prep03.IsKappaSetup G Mstar A (Prep03.cent (sigmaCore Mstar) (A : Set G))
      (A ⊔ Prep03.cent (sigmaCore Mstar) (A : Set G)) :=
    { ambient := ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative,
        hG.isSolvable_of_ne_top⟩
      isCoatom := hsetup.isCoatom_Mstar
      kappa_nonempty := hκ
      isHall_K := hAhall'
      A_eq := rfl
      Z_eq := rfl }
  obtain ⟨-, -, hderived⟩ := FNI_kappa_derived_complement h₃ h₄ G Mstar A _ _ hkappa2
  have hMs' : ⁅Mstar, Mstar⁆ = sigmaCore Mstar := by
    have hh1 : Prep03.IsSemidirect Mstar (sigmaCore Mstar) (⊥ ⊔ A) := by
      rw [bot_sup_eq]; exact isSemidirect_of_isInternalSemidirectProduct hsemi
    have hh2 : Prep03.IsSemidirect ((⊥ : Subgroup G) ⊔ A) ⊥ A :=
      ⟨bot_le, le_sup_right, fun x _ => Subgroup.mem_normalizer_iff.2 (by simp), rfl, by simp⟩
    have hh3 := hderived ⊥ hh1 hh2
    rwa [sup_bot_eq] at hh3
  have hCAcard : Nat.card ↥(sigmaCore Mstar ⊓ centralizer (A : Set G)) = q := by
    rw [show sigmaCore Mstar ⊓ centralizer (A : Set G)
      = Prep03.cent (sigmaCore Mstar) (A : Set G) from rfl, hCA]
  obtain ⟨hQnormal, hQsylow, -, hnilImp⟩ :=
    FTS_common_prime_fixed_core_fitting_envelope h₁ h₄ G hamb7 Mstar hsetup.isCoatom_Mstar hκ
      A hAhall q hq hCAcard
  have hnil : Group.IsNilpotent ↥(sigmaCore Mstar) := by
    by_contra hc
    exact hβ (hnilImp hc)
  have hKder : K ≤ ⁅sigmaCore Mstar, sigmaCore Mstar⁆ := by
    rw [← hCA]
    exact FTS_complement_fixed_core_contained_derived G hamb7 Mstar hsetup.isCoatom_Mstar A
      hAhall.1 hsemi
  have hSHall : IsHallPiSubgroupOf (sigmaPrimes Mstar) (sigmaCore Mstar) Mstar :=
    (h₂ G hamb2 Mstar hsetup.isCoatom_Mstar).1
  exact ⟨hnil, hsemi, hMs', hSHall, hqσ, hQnormal, hQsylow.2, hKS, hKder⟩

theorem not_isMulCommutative_pCoreOf_and_isSylow (hq : q.Prime) {Mstar : Subgroup G}
    (hSHall : IsHallPiSubgroupOf (sigmaPrimes Mstar) (sigmaCore Mstar) Mstar)
    (hqσ : q ∈ sigmaPrimes Mstar)
    (hQnormal : ((pCoreOf q Mstar).subgroupOf Mstar).Normal)
    (hQsylow : Nat.card ↥(pCoreOf q Mstar) = q ^ (Nat.card ↥Mstar).factorization q)
    (hnil : Group.IsNilpotent ↥(sigmaCore Mstar))
    {K : Subgroup G} (hKcard : Nat.card ↥K = q) (hKS : K ≤ sigmaCore Mstar)
    (hKder : K ≤ ⁅sigmaCore Mstar, sigmaCore Mstar⁆) :
    ¬ IsMulCommutative ↥(pCoreOf q Mstar) ∧
      Mstar ≤ normalizer ((pCoreOf q Mstar : Subgroup G) : Set G) ∧
      Prep08.IsSylowOf q (pCoreOf q Mstar) Mstar ∧ Prep08.IsSylowOf q (pCoreOf q Mstar) ⊤ := by
  have _i : Fact q.Prime := ⟨hq⟩
  have _hN := hQnormal
  have hQle : pCoreOf q Mstar ≤ Mstar := pCoreOf_le q Mstar
  have hnormQ : Mstar ≤ normalizer ((pCoreOf q Mstar : Subgroup G) : Set G) :=
    Subgroup.le_normalizer_of_normal_subgroupOf (hK := hQnormal) hQle
  have hSylowM : Prep08.IsSylowOf q (pCoreOf q Mstar) Mstar :=
    (Prep08.isSylowOf_iff_natCard hq hQle).2 hQsylow
  have hSylowG : Prep08.IsSylowOf q (pCoreOf q Mstar) ⊤ := by
    refine (Prep08.isSylowOf_iff_natCard hq le_top).2 ?_
    rw [hQsylow, Subgroup.card_top]
    exact congrArg (q ^ ·) (factorization_eq_of_mem_sigmaPrimes hqσ)
  refine ⟨?_, hnormQ, hSylowM, hSylowG⟩
  intro hQab
  have hQp : IsPGroup q ↥(pCoreOf q Mstar) := hSylowM.isPGroup
  have hQS : pCoreOf q Mstar ≤ sigmaCore Mstar :=
    le_sigmaCore_of_isPGroup hq hSHall hqσ hQle hQp
  have hfac : (Nat.card ↥Mstar).factorization q = (Nat.card ↥(sigmaCore Mstar)).factorization q :=
    factorization_natCard_eq_of_isHallPiSubgroup_subgroupOf hq hSHall.1 hSHall.2 hqσ
  have hQcard : Nat.card ↥(pCoreOf q Mstar)
      = q ^ (Nat.card ↥(sigmaCore Mstar)).factorization q := by rw [hQsylow, hfac]
  have hnormS : sigmaCore Mstar ≤ normalizer ((pCoreOf q Mstar : Subgroup G) : Set G) :=
    le_trans (sigmaCore_le Mstar) hnormQ
  have hbot := inf_commutator_eq_bot_of_isMulCommutative hq hnil hQS hnormS hQcard hQab
  have hKQ : K ≤ pCoreOf q Mstar := by
    have hKM : K ≤ Mstar := hKS.trans (sigmaCore_le Mstar)
    have h1 : K.subgroupOf Mstar ≤ (pCoreOf q Mstar).subgroupOf Mstar := by
      refine le_of_isPGroup_of_normal_of_natCard_eq (L := ↥Mstar) hq ?_ ?_
      · rw [Nat.card_congr (subgroupOfEquivOfLe hQle).toEquiv, hQsylow]
      · exact IsPGroup.of_card (n := 1)
          (by rw [Nat.card_congr (subgroupOfEquivOfLe hKM).toEquiv, hKcard, pow_one])
    have h2 := Subgroup.map_mono (f := Mstar.subtype) h1
    rwa [Subgroup.map_subgroupOf_eq_of_le hKM, Subgroup.map_subgroupOf_eq_of_le hQle] at h2
  have hKbot : K = ⊥ := le_bot_iff.1 (hbot ▸ le_inf hKder hKQ)
  rw [hKbot, Subgroup.card_bot] at hKcard
  exact hq.ne_one hKcard.symm

theorem FTS_residual_partner_nilpotent_nonabelian_sylow
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_position.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_residual_rank_two_plane_partner_fitting.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_residual_partner_nilpotent_nonabelian_sylow.{u} := by
  intro G _ _ hG M K U A Mstar R H r hsetup hne
  have hq : (Nat.card ↥K).Prime := (h₆ G hG M K U A Mstar R H r hsetup).1
  obtain ⟨hnil, hsemi, hMs', hSHall, hqσ, hQnormal, hQsylow, hKS, hKder⟩ :=
    partner_structure_of_kappa_residual h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ h₉ hG hsetup hne
  obtain ⟨hQnonab, hQnorm, hQM, hQG⟩ :=
    not_isMulCommutative_pCoreOf_and_isSylow hq hSHall hqσ hQnormal hQsylow hnil rfl hKS hKder
  exact ⟨hnil, hsemi, hMs', hQnonab, hQnorm, hQM, hQG⟩

end

end CFSG.FeitThompson.Proofs
