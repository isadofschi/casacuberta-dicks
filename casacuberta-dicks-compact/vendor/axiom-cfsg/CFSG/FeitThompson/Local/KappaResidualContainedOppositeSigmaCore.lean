/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaResidualContainedOppositeSigmaCore.lean`.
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
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.InvariantComplementFittingSelfCentralizing
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedQuotientPrimeCommutator
import CFSG.FeitThompson.Local.PComplCoreCentralizerInAmbient
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DadeSignalizersCanonicalNormalHall
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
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
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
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
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type*} [Group G]

theorem commutator_eq_of_inf_centralizer_eq_bot [Finite G] {U K : Subgroup G}
    (hUab : IsMulCommutative ↥U) (hKU : K ≤ normalizer (U : Set G))
    (hcop : (Nat.card ↥K).Coprime (Nat.card ↥U))
    (hC : U ⊓ centralizer (K : Set G) = ⊥) : ⁅U, K⁆ = U := by
  set W : Subgroup G := U ⊔ K with hW
  have hUW : U ≤ W := le_sup_left
  have hKW : K ≤ W := le_sup_right
  have hUn : ((U.subgroupOf W)).Normal :=
    (normal_subgroupOf_iff_le_normalizer hUW).2 (sup_le le_normalizer hKU)
  have hUab' : IsMulCommutative ↥(U.subgroupOf W) := subgroupOf_isMulCommutative W U
  have hcop' : (Nat.card ↥(K.subgroupOf W)).Coprime (Nat.card ↥(U.subgroupOf W)) := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hKW).toEquiv,
      Nat.card_congr (subgroupOfEquivOfLe hUW).toEquiv]
    exact hcop
  have h := sup_inf_centralizer_commutator_eq (U.subgroupOf W) (K.subgroupOf W) hUab' hcop'
  have h2 := congrArg (fun S : Subgroup ↥W => S.map W.subtype) h
  simp only [Subgroup.map_sup, Subgroup.map_commutator, map_subgroupOf_eq_of_le hUW,
    map_subgroupOf_eq_of_le hKW] at h2
  have hfix : ((U.subgroupOf W) ⊓ centralizer ((K.subgroupOf W : Subgroup ↥W) : Set ↥W)).map
      W.subtype ≤ ⊥ := by
    rw [← hC]
    rintro x ⟨y, ⟨hyU, hyC⟩, rfl⟩
    refine ⟨hyU, mem_centralizer_iff.2 fun k hk => ?_⟩
    have := mem_centralizer_iff.1 hyC ⟨k, hKW hk⟩ (by simpa [mem_subgroupOf] using hk)
    exact congrArg Subtype.val this
  rw [le_bot_iff] at hfix
  rw [hfix, bot_sup_eq] at h2
  exact h2

theorem FTS_kappa_residual_contained_opposite_sigma_core
    (h₁ : Statements.FTS_kappa_residual_containing_complement_fitting.{u})
    (h₂ : Statements.FTS_kappa_residual_prime_overgroup_position.{u}) :
    Statements.FTS_kappa_residual_contained_opposite_sigma_core.{u} := by
  intro G _ _ hG r M K U A Mstar R H hP
  have hG' : Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable⟩
  have hsetup : Prep08.IsKappaResidualSetup M K U A Mstar R H r :=
    { isCoatom_M := hP.config.isCoatom
      kappa_nonempty := hP.config.kappaPrimes_nonempty
      isHall_K := ⟨hP.config.isHallKappa.1, hP.config.isHallKappa.2⟩
      isHall_U := ⟨hP.config.isHallCompl.1, hP.config.isHallCompl.2⟩
      semidirect_M := hP.config.isInternalSemidirectProduct
      semidirect_UK := hP.config.isInternalSemidirectProduct_complement
      isMulCommutative_U := hP.isMulCommutative_U
      centralizer_U := hP.centralizer_eq_bot
      U_ne_bot := hP.U_ne_bot
      A_eq := hP.A_eq
      isCoatom_Mstar := hP.isCoatom_Mstar
      exists_prime_order_le_K := hP.exists_prime_order_normalizer_le
      prime_r := hP.prime_r
      r_dvd := hP.dvd_natCard_U
      isSylow_R := (Prep08.isSylowOf_iff_natCard hP.prime_r hP.isSylowSubgroupOf_R.le).2
        hP.isSylowSubgroupOf_R.2
      isCoatom_H := hP.isCoatom_H
      normalizer_R_le := hP.normalizer_R_le }
  obtain ⟨hKprime, hUKH, -, -, -, -⟩ := h₂ G hG' M K U A Mstar R H r hsetup
  obtain ⟨⟨D, hDH, hsemi, hKD⟩, hall⟩ := h₁ G hG r M K U A Mstar R H hP
  obtain ⟨hKF, -⟩ := hall D hDH hsemi hKD
  set q : ℕ := Nat.card ↥K with hqdef
  have : Fact q.Prime := ⟨hKprime⟩
  have hFn : (fittingRaw ↥D).Normal := fittingRaw_normal ↥D
  have hFnil : Group.IsNilpotent ↥(fittingRaw ↥D) := isNilpotent_of_le_fittingRaw le_rfl
  obtain ⟨T, hTC, hTn, hTp, hTmax⟩ :=
    exists_normal_isPGroup_forall_le (q := q) (fittingRaw ↥D)
  set T' : Subgroup G := T.map D.subtype with hT'def
  have hT'D : T' ≤ D := map_subtype_le _
  have hKT' : K ≤ T' := by
    have h1 : K.subgroupOf D ≤ fittingRaw ↥D := by
      rw [← subgroupOf_fittingOfNormal D]
      exact comap_mono hKF
    have h2 : IsPGroup q ↥(K.subgroupOf D) :=
      IsPGroup.of_card (n := 1) (by
        rw [Nat.card_congr (subgroupOfEquivOfLe hKD).toEquiv, pow_one])
    have h3 := hTmax _ h1 h2
    have h4 := Subgroup.map_mono (f := D.subtype) h3
    rwa [map_subgroupOf_eq_of_le hKD] at h4
  have hT'norm : D ≤ normalizer (T' : Set G) := by
    refine (normal_subgroupOf_iff_le_normalizer hT'D).1 ?_
    rwa [hT'def, Subgroup.subgroupOf, comap_map_eq_self_of_injective D.subtype_injective]
  have hT'p : IsPGroup q ↥T' := hTp.map D.subtype
  set J : Subgroup G := sigmaCore H ⊔ T' with hJdef
  have hSH : sigmaCore H ≤ H := sigmaCore_le H
  have hHnS : H ≤ normalizer ((sigmaCore H : Subgroup G) : Set G) := le_normalizer_sigmaCore H
  have hJH : J ≤ H := sup_le hSH (hT'D.trans hDH)
  have hSJ : sigmaCore H ≤ J := le_sup_left
  have hHJ : H ≤ normalizer (J : Set G) := by
    intro h hh
    obtain ⟨s, hs, d, hd, rfl⟩ := hsemi.exists_mul hh
    exact mul_mem (Subgroup.le_normalizer (show s ∈ J from hSJ hs))
      (mem_normalizer_sup (hHnS (hDH hd)) (hT'norm hd))
  have hUH : U ≤ H := le_sup_left.trans hUKH
  have hKU : K ≤ normalizer (U : Set G) :=
    hP.config.isInternalSemidirectProduct_complement.right_le_normalizer
  have hKpi := isPiSubgroup_iff.1 hP.config.isHallKappa.isPiSubgroup
  have hUpi := isPiSubgroup_iff.1 hP.config.isHallCompl.isPiSubgroup
  have hcop : (Nat.card ↥K).Coprime (Nat.card ↥U) := by
    rw [← Nat.disjoint_primeFactors Nat.card_pos.ne' Nat.card_pos.ne', Finset.disjoint_left]
    intro p hpK hpU
    exact (hUpi p hpU).2.2 (hKpi p hpK)
  have hKne : K ≠ ⊥ := by
    intro h
    rw [hqdef, h, Subgroup.card_bot] at hKprime
    exact Nat.not_prime_one hKprime
  obtain ⟨k, hk, hk1⟩ : ∃ x ∈ K, x ≠ 1 := by
    rw [ne_eq, eq_bot_iff_forall] at hKne
    push Not at hKne
    exact hKne
  have hCUK : U ⊓ centralizer (K : Set G) = ⊥ := by
    refine le_bot_iff.1 ?_
    rw [← hP.centralizer_eq_bot k hk hk1]
    exact inf_le_inf_left _ (centralizer_le (by simpa using hk))
  have hUcomm : ⁅U, K⁆ = U :=
    commutator_eq_of_inf_centralizer_eq_bot hP.isMulCommutative_U hKU hcop hCUK
  have hUJ : U ≤ J := by
    rw [← hUcomm]
    exact commutator_le_of_le_of_le_normalizer hUH hHJ (hKT'.trans le_sup_right)
  have hdisj : sigmaCore H ⊓ T' = ⊥ :=
    le_bot_iff.1 ((inf_le_inf_left _ hT'D).trans hsemi.inf_eq_bot.le)
  have hT'nS : T' ≤ normalizer ((sigmaCore H : Subgroup G) : Set G) :=
    (hT'D.trans hDH).trans hHnS
  have hSJn : ((sigmaCore H).subgroupOf J).Normal :=
    (normal_subgroupOf_iff_le_normalizer hSJ).2 (hJH.trans hHnS)
  have hidx : ((sigmaCore H).subgroupOf J).index = Nat.card ↥T' := by
    have h1 := Subgroup.index_mul_card ((sigmaCore H).subgroupOf J)
    rw [Nat.card_congr (subgroupOfEquivOfLe hSJ).toEquiv,
      natCard_sup_eq_mul_of_le_normalizer hT'nS hdisj] at h1
    exact Nat.eq_of_mul_eq_mul_right Nat.card_pos (h1.trans (mul_comm _ _))
  have hcopUT : (Nat.card ↥U).Coprime (Nat.card ↥T') := by
    obtain ⟨n, hn⟩ := IsPGroup.iff_card.1 hT'p
    rw [hn]
    exact Nat.Coprime.pow_right n hcop.symm
  have hfin : U.subgroupOf J ≤ (sigmaCore H).subgroupOf J := by
    refine le_of_coprime_natCard_index ?_
    rw [Nat.card_congr (subgroupOfEquivOfLe hUJ).toEquiv, hidx]
    exact hcopUT
  have hlast := Subgroup.map_mono (f := J.subtype) hfin
  rwa [map_subgroupOf_eq_of_le hUJ, map_subgroupOf_eq_of_le hSJ] at hlast

end

end CFSG.FeitThompson.Proofs
