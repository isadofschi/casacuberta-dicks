/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AbelianAmbientCharacteristicChain.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Foundations.SylowNormalizerSelfNormalizing
import CFSG.FeitThompson.Local.AbelianAmbientTauTwoFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.ChiefFactorCentralizationFittingBound
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.ControlledPlaneCentralizersPrimeCore
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SplitKernelRemovalExponentAbelianSylow
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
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
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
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
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Topology.Sheaves.Presheaf

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G]

theorem isCyclic_of_isHallSubgroup {X : Type*} [Group X] [Finite X] [Group.IsSolvable X]
    {π : Set ℕ} {H K : Subgroup X} (hH : IsHallSubgroup π H) (hK : IsHallSubgroup π K)
    (hcyc : IsCyclic ↥H) : IsCyclic ↥K := by
  obtain ⟨g, hg⟩ := exists_map_conj_eq_of_isHallSubgroup hH hK
  have e := H.equivMapOfInjective (MulAut.conj g).toMonoidHom (MulAut.conj g).injective
  rw [show (MulAut.conj g).toMonoidHom = ((MulAut.conj g : X ≃* X) : X →* X) from rfl, hg] at e
  exact (MulEquiv.isCyclic e).1 hcyc

theorem isHallSubgroup_subgroupOf_of_le {X : Type*} [Group X] [Finite X] {π : Set ℕ}
    {H K L : Subgroup X} (hHK : H ≤ K) (hKL : K ≤ L)
    (h : IsHallSubgroup π (H.subgroupOf L)) : IsHallSubgroup π (H.subgroupOf K) where
  natCard := by
    rw [natCard_subgroupOf hHK, ← natCard_subgroupOf (hHK.trans hKL)]
    exact h.natCard
  index := by
    refine h.index.of_dvd ?_ Subgroup.index_ne_zero_of_finite
    change H.relIndex K ∣ H.relIndex L
    exact ⟨K.relIndex L, (Subgroup.relIndex_mul_relIndex H K L hHK hKL).symm⟩

theorem isMulCommutative_sup {X : Type*} [Group X] {H K : Subgroup X}
    (hH : IsMulCommutative ↥H) (hK : IsMulCommutative ↥K)
    (hcomm : ∀ x ∈ H, ∀ y ∈ K, x * y = y * x) : IsMulCommutative ↥(H ⊔ K) := by
  have := hH
  have := hK
  rw [← Subgroup.le_centralizer_iff_isMulCommutative]
  refine sup_le ?_ ?_
  · rw [Subgroup.le_centralizer_iff]
    exact sup_le (Subgroup.le_centralizer H)
      fun y hy => mem_centralizer_iff.2 fun x hx => hcomm x hx y hy
  · rw [Subgroup.le_centralizer_iff]
    exact sup_le (fun x hx => mem_centralizer_iff.2 fun y hy => (hcomm x hx y hy).symm)
      (Subgroup.le_centralizer K)

theorem mul_comm_of_isHallSubgroup_of_isNilpotent [Finite G] {π : Set ℕ} {F Y : Subgroup G}
    (hnil : Group.IsNilpotent ↥F) (hYF : Y ≤ F) (hY : IsHallSubgroup π (Y.subgroupOf F))
    (hYab : IsMulCommutative ↥Y) : ∀ x ∈ F, ∀ y ∈ Y, x * y = y * x := by
  have := hnil
  have : IsMulCommutative ↥(Y.subgroupOf F) :=
    isMulCommutative_subgroupOf_of_isMulCommutative hYab
  have heq : Y.subgroupOf F = sylowPiPart π ↥F := hY.eq_sylowPiPart
  have hcent : centralizer ((Y.subgroupOf F : Subgroup ↥F) : Set ↥F) = ⊤ := by
    refine top_le_iff.1 ?_
    rw [← sylowPiPart_sup_compl π ↥F]
    refine sup_le ?_ ?_
    · rw [← heq]; exact Subgroup.le_centralizer _
    · rw [heq]
      exact Subgroup.le_centralizer_iff.1
        (Subgroup.commutator_eq_bot_iff_le_centralizer.1 (commutator_sylowPiPart_compl π ↥F))
  intro x hx y hy
  have hxc : (⟨x, hx⟩ : ↥F) ∈ centralizer ((Y.subgroupOf F : Subgroup ↥F) : Set ↥F) := by
    rw [hcent]; exact mem_top _
  exact (congrArg Subtype.val
    (mem_centralizer_iff.1 hxc ⟨y, hYF hy⟩ (by simpa [mem_subgroupOf] using hy))).symm

theorem characteristic_subgroupOf_of_eq_pTorsion {p : ℕ} {A Q : Subgroup G}
    (hA : (A : Set G) = {x ∈ (Q : Set G) | x ^ p = 1}) : (A.subgroupOf Q).Characteristic := by
  have hmem : ∀ x : ↥Q, x ∈ A.subgroupOf Q ↔ x ^ p = 1 := by
    intro x
    rw [mem_subgroupOf, ← SetLike.mem_coe, hA]
    refine ⟨fun h => Subtype.ext (by simpa using h.2), fun h => ⟨x.2, ?_⟩⟩
    have := congrArg (Subtype.val (p := fun z => z ∈ Q)) h
    simpa using this
  refine Subgroup.characteristic_iff_map_le.2 fun φ => ?_
  rintro y ⟨x, hx, rfl⟩
  rw [SetLike.mem_coe, hmem] at hx
  rw [hmem, ← map_pow, hx, map_one]

theorem isHallSubgroup_singleton_subgroupOf {X Q : Subgroup G} [Finite G] {p : ℕ} [Fact p.Prime]
    (hQX : Q ≤ X) (hQ : Nat.card ↥Q = p ^ (Nat.card G).factorization p) :
    IsHallSubgroup ({p} : Set ℕ) (Q.subgroupOf X) := by
  have hc : Nat.card ↥(Q.subgroupOf X) = p ^ (Nat.card ↥X).factorization p :=
    natCard_subgroupOf_eq_pow_factorization hQ hQX
  have h := isHallSubgroup_sylow (Sylow.ofCard (Q.subgroupOf X) hc)
  rwa [Sylow.coe_ofCard] at h

theorem notMem_tau3Primes_of_mem_tauTwoPrimes {M : Subgroup G} {q : ℕ}
    (h : q ∈ tauTwoPrimes M) : q ∉ tau3Primes M := by
  intro h3
  have h2 := (mem_tauTwoPrimes_iff.1 h).2.2
  have := (mem_tau3Primes_iff.1 h3).2.2.2.1
  omega

theorem le_of_isHallPiSubgroup_normal_subgroupOf [Finite G] {π : Set ℕ} {E Y Q : Subgroup G}
    (hn : (Y.subgroupOf E).Normal) (hY : IsHallPiSubgroup π (Y.subgroupOf E))
    (hQE : Q ≤ E) (hQ : IsPiSubgroup π Q) : Q ≤ Y := by
  have := hn
  have hQ' : IsPiSubgroup π (Q.subgroupOf E) := by
    rw [isPiSubgroup_iff, natCard_subgroupOf hQE]
    exact isPiSubgroup_iff.1 hQ
  have hle := hY.le_of_isPiSubgroup hQ'
  intro x hx
  have hmem : (⟨x, hQE hx⟩ : ↥E) ∈ Q.subgroupOf E := by simpa [mem_subgroupOf] using hx
  simpa [mem_subgroupOf] using hle hmem

theorem FBG_abelian_ambient_characteristic_chain
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_full_central_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_abelian_ambient_characteristic_chain.{u} := by
  intro G _ _ hG M p A E P E₁ E₂ E₃ K hsetup hdec
  have hodd := hG.odd_natCard
  have hsimple := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hsolv := hG.isSolvable
  have hGosm : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G := ⟨hodd, hsimple, hna, hsolv⟩
  obtain ⟨hMc, hp, hpσ, hAM, hplane, hEM, hsd, hAE, hPab, ⟨S, hS⟩, hAP⟩ := id hsetup
  have hfp : Fact p.Prime := ⟨hp⟩
  have hosp : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane p M A := ⟨hMc, hp, hpσ, hAM, hplane⟩
  have hsc : _root_.CFSG.FeitThompson.IsSigmaComplement M E := ⟨hMc, hsd⟩
  have hPcardG : Nat.card ↥P = p ^ (Nat.card G).factorization p := by
    rw [← hS]; exact S.card_eq_multiplicity
  have hallab : ∀ R : Sylow p G, IsMulCommutative ↥(R : Subgroup G) := fun R =>
    isMulCommutative_of_natCard_eq_pow_factorization hPab hPcardG R.card_eq_multiplicity
  obtain ⟨hrank, -, hsylP4, -⟩ := h₄ G hGosm p M A hosp
  have hpτ₂ : p ∈ tauTwoPrimes M := mem_tauTwoPrimes_iff.2 ⟨hp, hpσ, hrank⟩
  have hEne : E ≠ ⊤ := fun h => hMc.1 (top_le_iff.1 (h ▸ hEM))
  have hEsolv : Group.IsSolvable ↥E := hsolv E hEne
  obtain ⟨-, -, -, -, -, hPZF⟩ :=
    FBG_abelian_ambient_tau_two_fitting h₁ h₃ h₄ h₅ G hG M p A E P hsetup
  have hPF : P ≤ mixedFitting E := hPZF.trans (centreIn_le _)
  have hPE : P ≤ E := hPF.trans (mixedFitting_le E)
  obtain ⟨-, hE₂ab, hn₂, -⟩ := by
    letI : Fintype G := Fintype.ofFinite G
    exact h₂ G ⟨hodd, hsimple, hna, hsolv⟩ M hMc E hsd p hpτ₂ hallab E₂
      ⟨hdec.le_E_E₂, hdec.hall_E₂⟩
  have hn₃ : (E₃.subgroupOf E).Normal := hdec.semidirect_outer.normal_subgroupOf
  obtain ⟨F₁, F₂, F₃, hsplit, -⟩ := FNI_sigma_complement_three_factors h₁ G hGosm M E hsc
  have hcyc₁ : IsCyclic ↥E₁ := by
    refine (MulEquiv.isCyclic (subgroupOfEquivOfLe hdec.le_E_E₁)).1 ?_
    refine isCyclic_of_isHallSubgroup (isHallSubgroup_iff_isHallPiSubgroup.2 hsplit.isHall_E₁)
      (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₁) ?_
    exact (MulEquiv.isCyclic (subgroupOfEquivOfLe hsplit.le_E₁)).2 hsplit.isCyclic_E₁
  have hcyc₃ : IsCyclic ↥E₃ := by
    refine (MulEquiv.isCyclic (subgroupOfEquivOfLe hdec.le_E_E₃)).1 ?_
    refine isCyclic_of_isHallSubgroup (isHallSubgroup_iff_isHallPiSubgroup.2 hsplit.isHall_E₃)
      (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₃) ?_
    exact (MulEquiv.isCyclic (subgroupOfEquivOfLe hsplit.le_E₃)).2 hsplit.isCyclic_E₃
  have hE₃ab : IsMulCommutative ↥E₃ := hcyc₃.isMulCommutative
  have hcop : ∀ q ∈ tauTwoPrimes M, q ∉ tau3Primes M :=
    fun _ hq => notMem_tau3Primes_of_mem_tauTwoPrimes hq
  have hcomm₂₃ : ∀ x ∈ E₂, ∀ y ∈ E₃, x * y = y * x := by
    have hc := (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₂).coprime_natCard
      (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₃) hcop
    have hcm := Subgroup.commute_of_normal_of_disjoint _ _ hn₂ hn₃
      (Subgroup.disjoint_of_coprime_natCard hc)
    intro x hx y hy
    exact congrArg Subtype.val (hcm ⟨x, hdec.le_E_E₂ hx⟩ ⟨y, hdec.le_E_E₃ hy⟩
      (by simpa [mem_subgroupOf] using hx) (by simpa [mem_subgroupOf] using hy))
  have hKab : IsMulCommutative ↥K := by
    rw [hdec.K_eq]; exact isMulCommutative_sup hE₂ab hE₃ab hcomm₂₃
  have hKE : K ≤ E := by rw [hdec.K_eq]; exact sup_le hdec.le_E_E₂ hdec.le_E_E₃
  have hKsub : K.subgroupOf E = E₂.subgroupOf E ⊔ E₃.subgroupOf E := by
    rw [hdec.K_eq, Subgroup.subgroupOf_sup hdec.le_E_E₂ hdec.le_E_E₃]
  have hnK : (K.subgroupOf E).Normal := by
    rw [hKsub]; exact Subgroup.sup_normal _ _
  have hKhall : IsHallSubgroup (tauTwoPrimes M ∪ tau3Primes M) (K.subgroupOf E) := by
    rw [hKsub]
    exact (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₂).sup
      (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₃) hcop
  have hKnil : Group.IsNilpotent ↥K := by
    have := hKab; exact isNilpotent_of_isMulCommutative ↥K
  have hKF : K ≤ mixedFitting E := by
    rw [mixedFitting_eq]; exact le_map_fittingRaw_subtype hKE hnK hKnil
  have hFnil : Group.IsNilpotent ↥(mixedFitting E) := isNilpotent_mixedFitting E
  have hKhallF : IsHallSubgroup (tauTwoPrimes M ∪ tau3Primes M) (K.subgroupOf (mixedFitting E)) :=
    isHallSubgroup_subgroupOf_of_le hKF (mixedFitting_le E) hKhall
  have hcommF := mul_comm_of_isHallSubgroup_of_isNilpotent hFnil hKF hKhallF hKab
  have hKZ : K ≤ centreIn (mixedFitting E) := by
    rw [centreIn_eq]
    refine le_inf hKF fun y hy => ?_
    rw [mem_centralizer_iff]
    exact fun x hx => hcommF x hx y hy
  have hPpi : IsPiSubgroup (tauTwoPrimes M) P :=
    ((isPiSubgroup_singleton_iff hp P).2 (IsPGroup.of_card hPcardG)).mono
      (Set.singleton_subset_iff.2 hpτ₂)
  have hPE₂ : P ≤ E₂ :=
    le_of_isHallPiSubgroup_normal_subgroupOf hn₂ hdec.hall_E₂ hPE hPpi
  have hPM : P ≤ M := hPE.trans hEM
  have hAchar : (A.subgroupOf P).Characteristic := by
    have hPsylM : _root_.CFSG.FeitThompson.IsSylowIn p M P :=
      (_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hp hPM).2
        (natCard_eq_pow_factorization_of_le hp hPM hPcardG)
    exact characteristic_subgroupOf_of_eq_pTorsion ((hsylP4 P hPsylM).2 hAP).1
  have hPchar : (P.subgroupOf E₂).Characteristic := by
    have := hE₂ab
    have : Group.IsNilpotent ↥E₂ := isNilpotent_of_isMulCommutative ↥E₂
    exact (isHallSubgroup_singleton_subgroupOf hPE₂ hPcardG).characteristic
  have hE₂char : (E₂.subgroupOf K).Characteristic := by
    have := hKnil
    refine IsHallSubgroup.characteristic (π := tauTwoPrimes M) ?_
    exact isHallSubgroup_subgroupOf_of_le (hdec.K_eq ▸ le_sup_left) hKE
      (isHallSubgroup_iff_isHallPiSubgroup.2 hdec.hall_E₂)
  have hKchar : (K.subgroupOf (mixedFitting E)).Characteristic := by
    have := hFnil
    exact hKhallF.characteristic
  exact ⟨hcyc₁, hcyc₃, hKab, hnK, hKZ, hAP, hPE₂, hdec.K_eq ▸ le_sup_left, hKF, hAchar, hPchar,
    hE₂char, hKchar⟩

end

end CFSG.FeitThompson.Proofs
