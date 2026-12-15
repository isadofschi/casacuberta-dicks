/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonuniqueScnControlsNormalizers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
import CFSG.FeitThompson.Definitions.MaximalANormalizedQSubgroups
import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Local.AbelianSylowRankTwoLocalConstraint
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ConstrainedCentralizerCoreCoverage
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.MaximalNormalizedPSubgroupSingletonTrivial
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonuniqueScnAuxiliaryPrime
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeExtensionMaximalInvariantSubgroup
import CFSG.FeitThompson.Local.SelfCentralizingAbelianSylowConstraint
import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SubnormalConstrainedTransitivity
import CFSG.FeitThompson.Local.ThompsonTransitivityRankThreeScn
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.Module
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
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] {p : ℕ}

theorem subgroupPrimeSupport_eq_singleton_of_isPGroup [Finite G] (hp : p.Prime) {A : Subgroup G}
    (hA : IsPGroup p ↥A) (hAbot : A ≠ ⊥) : subgroupPrimeSupport A = {p} := by
  have := Fact.mk hp
  obtain ⟨n, hn⟩ := hA.exists_card_eq
  have hn0 : n ≠ 0 := by
    rintro rfl
    exact hAbot (Subgroup.card_eq_one.1 (by simpa using hn))
  rw [subgroupPrimeSupport_def, hn, Nat.primeFactors_pow _ hn0, hp.primeFactors]
  simp

theorem normalizer_le_of_le_inf_of_scn [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hp : p.Prime) (P : Sylow p G) {A M R : Subgroup G}
    (hAnormal : (A.subgroupOf (P : Subgroup G)).Normal)
    (hAself : centralizer (A : Set G) ⊓ (P : Subgroup G) = A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hAtwo : ∃ M₁ M₂ : Subgroup G, IsCoatom M₁ ∧ IsCoatom M₂ ∧ A ≤ M₁ ∧ A ≤ M₂ ∧ M₁ ≠ M₂)
    (hM : IsCoatom M) (hCM : centralizer (A : Set G) ≤ M)
    (hAR : A ≤ R) (hRPM : R ≤ (P : Subgroup G) ⊓ M) :
    normalizer (R : Set G) ≤ M := by
  have := Fact.mk hp
  have hAP : A ≤ (P : Subgroup G) := hAself ▸ inf_le_right
  have hAcomm : IsMulCommutative ↥A := isMulCommutative_of_inf_centralizer_eq hAself
  have hA3 : 3 ∈ elementaryAbelianRanks p ↥A := (le_elementaryAbelianPRank_iff hp.one_lt).1 hArank
  have hA2 : 2 ∈ elementaryAbelianRanks p ↥A := mem_elementaryAbelianRanks_of_le (by omega) hA3
  have hAne : A ≠ ⊥ := ne_bot_of_two_mem_elementaryAbelianRanks hp hA2
  have hApg : IsPGroup p ↥A := P.isPGroup.to_le hAP
  have hπ : subgroupPrimeSupport A = {p} :=
    subgroupPrimeSupport_eq_singleton_of_isPGroup hp hApg hAne
  have hcon : IsConstrained A :=
    isConstrained_of_normal_selfCentralizing_sylow hna hodd hsolv hp P hAnormal hAself hA2
  obtain ⟨q, hq, hqp, J, hJM, hJnormal, hJpg, hJne, hJctrl⟩ :=
    exists_prime_ne_normal_isPGroup_forall_normalizer_le_of_scn hna hodd hsolv hp
      (P := (P : Subgroup G)) P.card_eq_multiplicity hAP hAnormal hAcomm
      (by rw [inf_comm]; exact hAself) hArank hAtwo hM hCM
  have hconj : ∀ Q₁ ∈ maximalNormalizedPSubgroups A q, ∀ Q₂ ∈ maximalNormalizedPSubgroups A q,
      ∃ k ∈ constrainedCentralizerCore A, (MulAut.conj k⁻¹ • Q₁ : Subgroup G) = Q₂ := by
    intro Q₁ hQ₁ Q₂ hQ₂
    rw [constrainedCentralizerCore_eq_pComplCoreIn_centralizer hp hApg hAne]
    exact exists_mem_pComplCoreIn_centralizer_conj_inv_smul_eq_of_rank_three_sylow hna hodd hsolv
      hp P hAnormal hAself hA3 hq hqp hQ₁ hQ₂
  have hRP : R ≤ (P : Subgroup G) := hRPM.trans inf_le_left
  have hRM : R ≤ M := hRPM.trans inf_le_right
  have hRpg : IsPGroup p ↥R := P.isPGroup.to_le hRP
  have hPnormA : (P : Subgroup G) ≤ normalizer (A : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hAP).1 hAnormal
  have hARnormal : (A.subgroupOf R).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hAR).2 (hRP.trans hPnormA)
  have hRtop : R < ⊤ := lt_of_le_of_lt hRM (lt_top_iff_ne_top.2 hM.1)
  have hRπ : IsPiSubgroup (subgroupPrimeSupport A) R := by
    rw [hπ]; exact (isPiSubgroup_singleton_iff hp R).2 hRpg
  have hqπ : q ∉ subgroupPrimeSupport A := by rw [hπ]; simpa using hqp
  have hRJ : R ≤ normalizer (J : Set G) :=
    hRM.trans ((Subgroup.normal_subgroupOf_iff_le_normalizer hJM).1 hJnormal)
  obtain ⟨Q, hQ, hJQ⟩ := exists_mem_maximalNormalizedPSubgroups_ge (A := R) hJpg hRJ
  have htrans := exists_mem_constrainedCentralizerCore_conj_smul_eq_of_isSubnormal hna hsolv
    (bot_lt_iff_ne_bot.2 hAne) hcon hq hqπ hAR hRtop hRπ hARnormal.isSubnormal hconj
  intro x hx
  have hxR : (MulAut.conj x⁻¹ • R : Subgroup G) = R :=
    conj_smul_eq_self_iff_mem_normalizer.2 (inv_mem hx)
  obtain ⟨c, hc, hceq⟩ := htrans Q hQ _ (smul_mem_maximalNormalizedPSubgroups hxR hQ)
  have hcM : c ∈ M :=
    hCM (Subgroup.centralizer_le (SetLike.coe_subset_coe.2 hAR)
      (constrainedCentralizerCore_le_centralizer R hc))
  have h1 : (MulAut.conj (x * c⁻¹) • Q : Subgroup G) = Q := by
    rw [map_mul, mul_smul, hceq, map_inv, smul_inv_smul]
  have h2 : x * c⁻¹ ∈ M :=
    hJctrl Q (isPGroup_of_mem hQ) hJQ (conj_smul_eq_self_iff_mem_normalizer.1 h1)
  simpa using mul_mem h2 hcM

theorem sylow_le_of_scn [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hp : p.Prime) (P : Sylow p G) {A M : Subgroup G}
    (hAnormal : (A.subgroupOf (P : Subgroup G)).Normal)
    (hAself : centralizer (A : Set G) ⊓ (P : Subgroup G) = A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hAtwo : ∃ M₁ M₂ : Subgroup G, IsCoatom M₁ ∧ IsCoatom M₂ ∧ A ≤ M₁ ∧ A ≤ M₂ ∧ M₁ ≠ M₂)
    (hM : IsCoatom M) (hCM : centralizer (A : Set G) ≤ M) :
    (P : Subgroup G) ≤ M := by
  have hAP : A ≤ (P : Subgroup G) := hAself ▸ inf_le_right
  have hAcomm : IsMulCommutative ↥A := isMulCommutative_of_inf_centralizer_eq hAself
  have hAM : A ≤ M := (Subgroup.le_centralizer A).trans hCM
  have hPnormA : (P : Subgroup G) ≤ normalizer (A : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hAP).1 hAnormal
  exact hPnormA.trans (normalizer_le_of_le_inf_of_scn hna hodd hsolv hp P hAnormal hAself hArank
    hAtwo hM hCM le_rfl (le_inf hAP hAM))

theorem normalizer_sylow_le_of_scn [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hp : p.Prime) (P : Sylow p G) {A M : Subgroup G}
    (hAnormal : (A.subgroupOf (P : Subgroup G)).Normal)
    (hAself : centralizer (A : Set G) ⊓ (P : Subgroup G) = A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hAtwo : ∃ M₁ M₂ : Subgroup G, IsCoatom M₁ ∧ IsCoatom M₂ ∧ A ≤ M₁ ∧ A ≤ M₂ ∧ M₁ ≠ M₂)
    (hM : IsCoatom M) (hCM : centralizer (A : Set G) ≤ M) :
    normalizer ((P : Subgroup G) : Set G) ≤ M :=
  normalizer_le_of_le_inf_of_scn hna hodd hsolv hp P hAnormal hAself hArank hAtwo hM hCM
    (hAself ▸ inf_le_right)
    (le_inf le_rfl (sylow_le_of_scn hna hodd hsolv hp P hAnormal hAself hArank hAtwo hM hCM))

end

end CFSG.FeitThompson
