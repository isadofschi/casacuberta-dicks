/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/MinimalSimpleProperSubgroupPLengthOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.DadeData
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.SolvableHallExistence
import CFSG.FeitThompson.Local.AlphaCoreCentralizerCyclicSylow
import CFSG.FeitThompson.Local.AlphaCoreNormalHall
import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PElementNormalSubgroupPLength
public import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneQuotientLift
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeCentralizerCommutatorPrimeLength
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
import CFSG.FeitThompson.Local.RankTwoPCoreSeriesAbelianTop
import CFSG.FeitThompson.Local.SigmaHallInDerivedSubgroup
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
import CFSG.FeitThompson.OddOrder.RegularPrimeActionLargeAbelianization
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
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
public import Mathlib.Topology.Sheaves.Presheaf
import Mathlib

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

theorem pElements_subset_of_isHallSubgroup {X : Type*} [Group X] [Finite X] {π : Set ℕ}
    {B : Subgroup X} [B.Normal] (hB : IsHallSubgroup π B) {p : ℕ} (hpp : p.Prime) (hp : p ∈ π) :
    pElements p X ⊆ (B : Set X) := by
  intro y hy
  obtain ⟨n, hn⟩ := mem_pElements.1 hy
  refine (hB.isHallPiSubgroup.mem_iff y).2 fun r hr => ?_
  rw [hn] at hr
  obtain ⟨hrp, hrd, -⟩ := Nat.mem_primeFactors.1 hr
  exact ((Nat.prime_dvd_prime_iff_eq hrp hpp).1 (hrp.dvd_of_dvd_pow hrd)) ▸ hp

variable {G : Type*} [Group G] [Finite G]

theorem HasPLengthLeOne.mono {p : ℕ} [Fact p.Prime] {H M : Subgroup G}
    (hHM : H ≤ M) (hM : HasPLengthLeOne p ↥M) : HasPLengthLeOne p ↥H :=
  HasPLengthLeOne.of_surjective (f := (Subgroup.subgroupOfEquivOfLe hHM).toMonoidHom)
    (MulEquiv.surjective _) (hM.subgroup (H.subgroupOf M))

theorem hasPLengthLeOne_of_isCoatom [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    {M : Subgroup G} (hM : IsCoatom M) {p : ℕ} (hp : p.Prime) : HasPLengthLeOne p ↥M := by
  have := Fact.mk hp
  have hMsolv : Group.IsSolvable ↥M := hsolv M hM.1
  rcases Classical.em (p ∣ Nat.card ↥M) with hpM | hpM
  swap
  · exact hasPLengthLeOne_of_not_dvd_card hpM
  have hModd : Odd (Nat.card ↥M) := hodd.of_dvd_nat M.card_subgroup_dvd_card
  have hpodd : Odd p := hModd.of_dvd_nat hpM
  rcases Classical.em (p ∈ alphaPrimes ↥M) with hpα | hpα
  swap
  · have hrank : elementaryAbelianPRank p ↥M ≤ 2 := by
      by_contra h
      exact hpα (mem_alphaPrimes.2 ⟨hp, by omega⟩)
    rw [hasPLengthLeOne_iff_not_dvd_index_pComplPCore, Subgroup.index_eq_card]
    exact not_dvd_natCard_quotient_pComplPCore hp hpodd hModd hrank
  have hBnormal := alphaCore_normal ↥M
  have hBhall : IsHallSubgroup (alphaPrimes ↥M) (alphaCore ↥M) :=
    isHallSubgroup_alphaCore hna hodd hsolv hM
  obtain ⟨K, hK⟩ := exists_isHallSubgroup (X := ↥M) (alphaPrimes ↥M)ᶜ
  have hcompl : (alphaCore ↥M).IsComplement' K :=
    hBhall.isComplement' hK (fun q hq hq' => hq' hq)
      (fun q _ => (Classical.em (q ∈ alphaPrimes ↥M)).imp id id)
  have hsup : alphaCore ↥M ⊔ K = ⊤ := hcompl.sup_eq_top
  have hinf : alphaCore ↥M ⊓ K = ⊥ := disjoint_iff.1 hcompl.disjoint
  have hBcomm : alphaCore ↥M = ⁅alphaCore ↥M, K⁆ :=
    eq_commutator_of_isSolvable_of_le_commutator _ _ hsup hinf
      (alphaCore_le_commutator hna hodd hsolv hM)
  have hcop : (Nat.card ↥(alphaCore ↥M)).Coprime (Nat.card ↥K) :=
    hBhall.natCard.coprime_of_compl hK.natCard Nat.card_pos.ne' Nat.card_pos.ne'
  have hMnt : Nontrivial ↥M := by
    rw [← Finite.one_lt_card_iff_nontrivial]
    exact lt_of_lt_of_le hp.one_lt (Nat.le_of_dvd Nat.card_pos hpM)
  obtain ⟨q, hq, hqdvd⟩ := Nat.exists_prime_and_dvd
    (n := Nat.card (↥M ⧸ _root_.commutator ↥M))
    (by have := one_lt_card_quotient_commutator (K := ↥M); omega)
  have hqidx : q ∣ (_root_.commutator ↥M).index := by rwa [Subgroup.index_eq_card]
  have hqσ : q ∉ sigmaPrimes M := fun h =>
    not_dvd_index_commutator_of_mem_sigmaPrimes hna hodd hsolv hM h hqidx
  have hqα : q ∉ alphaPrimes ↥M := fun h =>
    hqσ (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hM h)
  have hqM : q ∣ Nat.card ↥M := hqidx.trans (Subgroup.index_dvd_card _)
  have hqK : ¬ q ∣ K.index := by
    intro h
    exact hqα (by
      simpa using isPiNumber_iff.1 hK.index q
        (Nat.mem_primeFactors.2 ⟨hq, h, Subgroup.index_ne_zero_of_finite⟩))
  have hfact : (Nat.card ↥K).factorization q = (Nat.card ↥M).factorization q := by
    have h := Subgroup.card_mul_index K
    have h0 : (Nat.card ↥K).factorization q + K.index.factorization q
        = (Nat.card ↥M).factorization q := by
      rw [← h, Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite]
      simp
    rw [Nat.factorization_eq_zero_of_not_dvd hqK] at h0
    omega
  have := Fact.mk hq
  obtain ⟨Qk⟩ : Nonempty (Sylow q ↥K) := inferInstance
  set Q : Subgroup ↥M := (Qk : Subgroup ↥K).map K.subtype with hQdef
  have hQK : Q ≤ K := Subgroup.map_subtype_le _
  have hQcard : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q := by
    rw [hQdef, Subgroup.card_map_of_injective K.subtype_injective, Qk.card_eq_multiplicity, hfact]
  have hqpos : 0 < (Nat.card ↥M).factorization q :=
    hq.factorization_pos_of_dvd Nat.card_pos.ne' hqM
  set Q' : Subgroup G := Q.map M.subtype with hQ'def
  have hQ'M : Q' ≤ M := Subgroup.map_subtype_le _
  have hQ'card : Nat.card ↥Q' = q ^ (Nat.card ↥M).factorization q := by
    rw [hQ'def, Subgroup.card_map_of_injective M.subtype_injective, hQcard]
  have hQ'ne : Q' ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hQ'card
    have : q ^ (Nat.card ↥M).factorization q ≠ 1 :=
      Nat.ne_of_gt (Nat.one_lt_pow (by omega) hq.one_lt)
    omega
  obtain ⟨x, hxQ', hxo, hxcyc⟩ :=
    exists_mem_orderOf_eq_isCyclic_of_notMem_sigmaPrimes hna hodd hsolv hM hq hqσ hQ'M hQ'card hQ'ne
  obtain ⟨y, hyQ, hyx⟩ := hxQ'
  have hyK : (zpowers y : Subgroup ↥M) ≤ K := Subgroup.zpowers_le_of_mem (hQK hyQ)
  have hyorder : orderOf y = q := by
    rw [← hxo, ← hyx]
    exact (Subgroup.orderOf_coe y).symm
  have hycard : Nat.card ↥(zpowers y : Subgroup ↥M) = q := by rw [Nat.card_zpowers, hyorder]
  have hZ : IsZGroup
      (centralizer ((zpowers y : Subgroup ↥M) : Set ↥M) ⊓ alphaCore ↥M : Subgroup ↥M) := by
    have key : ∀ C : Subgroup ↥M,
        C = centralizer ((zpowers y : Subgroup ↥M) : Set ↥M) ⊓ alphaCore ↥M → IsZGroup ↥C := by
      intro C hCeq
      rw [isZGroup_iff]
      intro r hr S
      have hCle : C ≤ alphaCore ↥M := hCeq.le.trans inf_le_right
      have hpush : Subgroup.map M.subtype (Subgroup.map C.subtype (S : Subgroup ↥C))
          ≤ Subgroup.map M.subtype (alphaCore ↥M) ⊓ centralizer ({x} : Set G) := by
        refine le_inf (Subgroup.map_mono ((Subgroup.map_subtype_le _).trans hCle)) ?_
        intro g hg
        obtain ⟨z, hz, rfl⟩ := hg
        obtain ⟨w, -, rfl⟩ := hz
        rw [Subgroup.mem_centralizer_iff]
        intro h hh
        simp only [Set.mem_singleton_iff] at hh
        subst hh
        have hwC : (w : ↥M) ∈ centralizer ((zpowers y : Subgroup ↥M) : Set ↥M) :=
          (Subgroup.mem_inf.1 (hCeq.le w.2)).1
        have hc := Subgroup.mem_centralizer_iff.1 hwC y (Subgroup.mem_zpowers y)
        rw [← hyx]
        exact congrArg M.subtype hc
      have hpg : IsPGroup r ↥(Subgroup.map M.subtype (Subgroup.map C.subtype (S : Subgroup ↥C))) :=
        (S.isPGroup.map C.subtype).map M.subtype
      have hcy := hxcyc r hr _ hpush hpg
      exact isCyclic_of_injective
        (((Subgroup.equivMapOfInjective _ C.subtype C.subtype_injective).trans
          (Subgroup.equivMapOfInjective _ M.subtype M.subtype_injective)) :
            ↥(S : Subgroup ↥C) ≃* _).toMonoidHom (MulEquiv.injective _)
    exact key _ rfl
  have hadm : IsAdmissibleCoprimeActionQuadruple ↥M (alphaCore ↥M) K (zpowers y) :=
    { isSolvable := hMsolv
      odd_card := hModd
      normal := hBnormal
      sup_eq_top := hsup
      inf_eq_bot := hinf
      coprime := hcop
      le := hyK
      prime_card := by rw [hycard]; exact hq
      isZGroup_centralizer := hZ }
  have hBlen : HasPLengthLeOne p ↥(alphaCore ↥M) := by
    have h := hasPLengthLeOne_commutator_of_admissible (p := p) hadm
    rwa [← hBcomm] at h
  exact hasPLengthLeOne_of_pElements_subset
    (pElements_subset_of_isHallSubgroup hBhall hp hpα) hBlen

theorem hasPLengthLeOne_of_ne_top [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    {H : Subgroup G} (hH : H ≠ ⊤) {p : ℕ} (hp : p.Prime) : HasPLengthLeOne p ↥H := by
  have := Fact.mk hp
  obtain ⟨M, hM, hHM⟩ := exists_isCoatom_ge_of_ne_top hH
  exact HasPLengthLeOne.mono hHM (hasPLengthLeOne_of_isCoatom hna hodd hsolv hM hp)

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson

universe u

theorem FTS_proper_subgroup_p_length_one :
    Statements.FTS_proper_subgroup_p_length_one.{u} := by
  intro G _ _ hG p hp H hH
  have := Fact.mk hp
  have := hG.isSimpleGroup
  have h := hasPLengthLeOne_of_ne_top hG.not_isMulCommutative hG.odd_natCard
    hG.isSolvable_of_ne_top hH hp
  rw [hasPLengthLeOne_iff_not_dvd_index_pComplPCore, pComplPCore_eq_comap] at h
  exact h

end

end CFSG.FeitThompson.Proofs
