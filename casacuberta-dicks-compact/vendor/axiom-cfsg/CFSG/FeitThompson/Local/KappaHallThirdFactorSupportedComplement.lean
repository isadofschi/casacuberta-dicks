/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaHallThirdFactorSupportedComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaPositiveMultipleCoreTrivialResidual
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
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
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type*} [Group G]

theorem cent_eq_centralizerIn (X Y : Subgroup G) :
    Prep03.cent X (Y : Set G) = Prep05.centralizerIn X Y := (rfl)

theorem isHallPiSubgroup_subgroupOf_of_isHallPiOf {π : Set ℕ} {Y X : Subgroup G}
    (h : Prep03.IsHallPiOf π Y X) : IsHallPiSubgroup π (Y.subgroupOf X) := by
  refine ⟨isPiSubgroup_iff.2 fun r hr => h.2.1 r ?_, fun r hr => h.2.2 r ?_⟩
  · rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe h.1).toEquiv] at hr
  · rwa [show (Y.subgroupOf X).index = Y.relIndex X from rfl] at hr

theorem le_of_isHallPiOf_of_le_normalizer [Finite G] {π : Set ℕ} {X H Y : Subgroup G}
    (hH : Prep03.IsHallPiOf π H X) (hnorm : X ≤ normalizer (H : Set G)) (hYX : Y ≤ X)
    (hY : ∀ r ∈ (Nat.card ↥Y).primeFactors, r ∈ π) : Y ≤ H := by
  have hnormal : (H.subgroupOf X).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hH.1).2 hnorm
  have hpi : IsPiSubgroup π (Y.subgroupOf X) := by
    refine isPiSubgroup_iff.2 fun r hr => hY r ?_
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hYX).toEquiv] at hr
  have hle := (isHallPiSubgroup_subgroupOf_of_isHallPiOf hH).le_of_isPiSubgroup hpi
  have := Subgroup.map_mono (f := X.subtype) hle
  rwa [Subgroup.map_subgroupOf_eq_of_le hYX, Subgroup.map_subgroupOf_eq_of_le hH.1] at this

theorem isTauFactorization_of_isThreeHallSetup [Fintype G] {M E E₁ E₂ E₃ : Subgroup G}
    (h : Prep03.IsThreeHallSetup G M E E₁ E₂ E₃) : Prep05.IsTauFactorization M E E₁ E₂ E₃ where
  isSigmaComplement := ⟨h.isCoatom, isInternalSemidirectProduct_of_isSemidirect h.decomp⟩
  le_E₁ := h.isHall_E₁.1
  le_E₂ := h.isHall_E₂.1
  le_E₃ := h.isHall_E₃.1
  hall_E₁ := isHallPiSubgroup_subgroupOf_of_isHallPiOf h.isHall_E₁
  hall_E₂ := isHallPiSubgroup_subgroupOf_of_isHallPiOf h.isHall_E₂
  hall_E₃ := isHallPiSubgroup_subgroupOf_of_isHallPiOf h.isHall_E₃
  semidirect_E := isInternalSemidirectProduct_of_isSemidirect h.decomp_outer
  semidirect_E₂₁ := isInternalSemidirectProduct_of_isSemidirect h.decomp_inner
  isCyclic_E₁ := h.isCyclic_E₁
  isCyclic_E₃ := h.isCyclic_E₃
  le_commutator_E₃ := h.le_derived_E₃
  normalizes_E₂E₃ := h.normal_E₂E₃
  centralizer_E₃ := h.cent_E₃

theorem exists_isCyclic_sylow_of_elementaryAbelianPRank_le_one [Finite G] {q : ℕ}
    (M : Subgroup G) (hq : q.Prime) (hodd : Odd q) (hr : elementaryAbelianPRank q ↥M ≤ 1) :
    ∃ S : Sylow q ↥M, IsCyclic ((S : Subgroup ↥M).map M.subtype : Subgroup G) := by
  have : Fact q.Prime := ⟨hq⟩
  obtain ⟨S⟩ : Nonempty (Sylow q ↥M) := inferInstance
  exact ⟨S, (isCyclic_map_subtype_iff _).2 ((forall_isCyclic_sylow_iff hq hodd).2 hr S)⟩

theorem FNI_kappa_third_supported_complement_action
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_tau13_nonfree_third_factor_structure.{u}) :
    Statements.FNI_kappa_third_supported_complement_action.{u} := by
  intro G _ _ M E E₁ E₂ E₃ K hsetup hK hKE hp
  obtain ⟨p, ⟨hpκ, hpτ₃⟩, hpdvd⟩ := hp
  have hpp : p.Prime := prime_of_mem_kappaPrimes hpκ
  have hKM : K ≤ M := hK.1
  have hEM : E ≤ M := hsetup.decomp.2.1
  have hMG : Nat.card ↥M ∣ Nat.card G := Subgroup.card_subgroup_dvd_card M
  have hoddG : Odd (Nat.card G) := hsetup.ambient.odd_natCard
  obtain ⟨x, hxK, hxo⟩ := exists_mem_orderOf_eq_of_dvd hpp hpdvd
  have hPcard : Nat.card ↥(zpowers x) = p := by rw [Nat.card_zpowers, hxo]
  have hPK : zpowers x ≤ K := zpowers_le.2 hxK
  have hPM : zpowers x ≤ M := hPK.trans hKM
  have hcycp : ∃ S : Sylow p ↥M, IsCyclic ((S : Subgroup ↥M).map M.subtype : Subgroup G) := by
    obtain ⟨-, -, -, S, hS, -⟩ := mem_kappaPrimes_iff.1 hpκ
    exact ⟨S, hS⟩
  have hPne : sigmaCore M ⊓ centralizer ((zpowers x : Subgroup G) : Set G) ≠ ⊥ :=
    inf_centralizer_ne_bot_of_mem_kappaPrimes hpp hcycp hpκ hPM hPcard
  have hPE₃ : zpowers x ≤ E₃ := by
    refine le_of_isHallPiOf_of_le_normalizer hsetup.isHall_E₃
      hsetup.decomp_outer.2.2.1 (hPK.trans hKE) ?_
    intro r hr
    rw [hPcard, hpp.primeFactors, Finset.mem_singleton] at hr
    exact hr ▸ hpτ₃
  have hx1 : x ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hxo
    exact hpp.one_lt.ne hxo
  have hPbot : (zpowers x : Subgroup G) ≠ ⊥ := fun h =>
    hx1 (Subgroup.mem_bot.1 (h ▸ mem_zpowers x))
  have hamb : Prep05.IsMinimalSimpleOdd G :=
    ⟨hsetup.ambient.odd_natCard, hsetup.ambient.isSimpleGroup,
      hsetup.ambient.not_isMulCommutative, hsetup.ambient.forall_isSolvable⟩
  obtain ⟨hE₂, hE₁, -, hnormal, hcent⟩ :=
    h₂ G hamb M E E₁ E₂ E₃ (isTauFactorization_of_isThreeHallSetup hsetup)
      ⟨x, hPE₃ (mem_zpowers x), hx1, hPne⟩
  have hCE : Prep05.centralizerIn (sigmaCore M) E ≠ ⊥ := by
    rw [← hcent _ (hPE₃.trans hsetup.isHall_E₃.1) hPbot]
    exact hPne
  obtain ⟨hπE, hrank, -⟩ := FNI_sigma_complement_prime_data h₁ G
    ⟨hsetup.ambient.odd_natCard, hsetup.ambient.isSimpleGroup,
      hsetup.ambient.not_isMulCommutative, hsetup.ambient.forall_isSolvable⟩
    M E ⟨hsetup.isCoatom, isInternalSemidirectProduct_of_isSemidirect hsetup.decomp⟩
  have hnotτ₂ : ∀ r ∈ (Nat.card ↥E).primeFactors, r ∉ tauTwoPrimes M := by
    intro r hr
    refine hsetup.isHall_E₂.2.2 r ?_
    rwa [hE₂, Subgroup.relIndex_bot_left]
  have hEκ : ∀ r ∈ (Nat.card ↥E).primeFactors, r ∈ kappaPrimes M := by
    intro r hr
    have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
    have hrE : r ∣ Nat.card ↥E := Nat.dvd_of_mem_primeFactors hr
    have hmem : r ∈ CFSG.FeitThompson.primeDivisorsOf ↥E := ⟨hrp, hrE⟩
    have hmem' := hπE ▸ hmem
    have hrM : r ∣ Nat.card ↥M := hmem'.1.2
    have hrσ : r ∉ sigmaPrimes M := hmem'.2
    obtain ⟨-, hr2⟩ := hrank r hmem
    have hr1 : elementaryAbelianPRank r ↥M ≤ 1 := by
      rcases Nat.lt_or_ge (elementaryAbelianPRank r ↥M) 2 with h | h
      · omega
      · exact absurd (mem_tauTwoPrimes_iff.2 ⟨hrp, hrσ, by omega⟩) (hnotτ₂ r hr)
    have hodd : Odd r := Odd.of_dvd_nat hoddG (hrM.trans hMG)
    have hcyc := exists_isCyclic_sylow_of_elementaryAbelianPRank_le_one M hrp hodd hr1
    obtain ⟨y, hyE, hyo⟩ := exists_mem_orderOf_eq_of_dvd hrp hrE
    have hQcard : Nat.card ↥(zpowers y) = r := by rw [Nat.card_zpowers, hyo]
    have hy1 : y ≠ 1 := by
      intro h
      rw [h, orderOf_one] at hyo
      exact hrp.one_lt.ne hyo
    have hQbot : (zpowers y : Subgroup G) ≠ ⊥ := fun h =>
      hy1 (Subgroup.mem_bot.1 (h ▸ mem_zpowers y))
    have hQE : (zpowers y : Subgroup G) ≤ E := zpowers_le.2 hyE
    refine mem_kappaPrimes_of_inf_centralizer_ne_bot hrp hrσ hcyc (hQE.trans hEM) hQcard ?_
    rw [show sigmaCore M ⊓ centralizer ((zpowers y : Subgroup G) : Set G)
        = Prep05.centralizerIn (sigmaCore M) (zpowers y) from rfl, hcent _ hQE hQbot]
    exact hCE
  have hKE' : K = E := by
    have hone : K.relIndex E = 1 := by
      by_contra hne
      have hne0 : K.relIndex E ≠ 0 :=
        show (K.subgroupOf E).index ≠ 0 from Subgroup.index_ne_zero_of_finite
      obtain ⟨r, hr⟩ := Nat.nonempty_primeFactors.2 (by omega : 1 < K.relIndex E)
      have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
      have hrd : r ∣ K.relIndex E := Nat.dvd_of_mem_primeFactors hr
      have hrE : r ∣ Nat.card ↥E := hrd.trans (Subgroup.relIndex_dvd_card _ _)
      have hrM : r ∣ K.relIndex M := by
        rw [← Subgroup.relIndex_mul_relIndex K E M hKE hEM]
        exact hrd.mul_right _
      refine hK.2.2 r (Nat.mem_primeFactors.2 ⟨hrp, hrM, ?_⟩)
        (hEκ r (Nat.mem_primeFactors.2 ⟨hrp, hrE, Nat.card_pos.ne'⟩))
      exact show (K.subgroupOf M).index ≠ 0 from Subgroup.index_ne_zero_of_finite
    exact le_antisymm hKE (Subgroup.relIndex_eq_one.1 hone)
  subst hKE'
  refine ⟨rfl, hE₂, hE₁, fun X hXK hX => hnormal X hXK hX, ?_, fun X hXK hX => ?_⟩
  · rw [cent_eq_centralizerIn]
    exact hCE
  · rw [cent_eq_centralizerIn, cent_eq_centralizerIn, hcent X hXK hX]

end

end CFSG.FeitThompson.Proofs
