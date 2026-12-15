/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/ThompsonTransitivityRankThreeScn.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
public import CFSG.FeitThompson.Definitions.MaximalANormalizedQSubgroups
import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
import CFSG.FeitThompson.Local.AbelianSylowRankTwoLocalConstraint
import CFSG.FeitThompson.Local.CentralRankThreeConstrainedTransitivity
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ConjugationUniqueMaximalOvergroup
public import CFSG.FeitThompson.Local.ConstrainedCentralizerCoreCoverage
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.SelfCentralizingAbelianSylowConstraint
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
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
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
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

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {G : Type*} [Group G] {p q : ℕ}

theorem constrainedCentralizerCore_eq_pComplCoreIn_centralizer [Finite G] (hp : p.Prime)
    {A : Subgroup G} (hA : IsPGroup p ↥A) (hAbot : A ≠ ⊥) :
    constrainedCentralizerCore A = pComplCoreIn p (centralizer (A : Set G)) := by
  rw [constrainedCentralizerCore_eq, subgroupPrimeSupportCompl_eq_of_isPGroup hp hA hAbot,
    map_piCore_setOf_prime_ne_eq_pComplCoreIn]

theorem exists_mem_pComplCoreIn_centralizer_conj_inv_smul_eq_of_rank_three_sylow [Finite G]
    [IsSimpleGroup G] (hGnc : ¬ IsMulCommutative G) (hGodd : Odd (Nat.card G))
    (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable ↥H) (hp : p.Prime) (P : Sylow p G)
    {A : Subgroup G} (hAnormal : (A.subgroupOf (P : Subgroup G)).Normal)
    (hAself : centralizer (A : Set G) ⊓ (P : Subgroup G) = A)
    (hA : 3 ∈ elementaryAbelianRanks p ↥A) (hq : q.Prime) (hqp : q ≠ p)
    {Q₁ Q₂ : Subgroup G} (hQ₁ : Q₁ ∈ maximalNormalizedPSubgroups A q)
    (hQ₂ : Q₂ ∈ maximalNormalizedPSubgroups A q) :
    ∃ k ∈ pComplCoreIn p (centralizer (A : Set G)), MulAut.conj k⁻¹ • Q₁ = Q₂ := by
  have hAP : A ≤ (P : Subgroup G) := hAself ▸ inf_le_right
  have hAcomm : IsMulCommutative ↥A := isMulCommutative_of_inf_centralizer_eq hAself
  have hA2 : 2 ∈ elementaryAbelianRanks p ↥A :=
    mem_elementaryAbelianRanks_of_le (Nat.le_succ 2) hA
  have hAne : A ≠ ⊥ := ne_bot_of_two_mem_elementaryAbelianRanks hp hA2
  have hAbot : ⊥ < A := bot_lt_iff_ne_bot.2 hAne
  have hAtop : A < ⊤ := lt_top_of_normal_selfCentralizing_sylow hGnc hp P hAP hA2
  have hcon : IsConstrained A :=
    isConstrained_of_normal_selfCentralizing_sylow hGnc hGodd hsolv hp P hAnormal hAself hA2
  have hApg : IsPGroup p ↥A := P.isPGroup.to_le hAP
  have hpi : subgroupPrimeSupportCompl A = {r : ℕ | r.Prime ∧ r ≠ p} :=
    subgroupPrimeSupportCompl_eq_of_isPGroup hp hApg hAne
  have hqπ : q ∉ subgroupPrimeSupport A :=
    (mem_subgroupPrimeSupportCompl_iff.1 (hpi ▸ (⟨hq, hqp⟩ : q ∈ {r : ℕ | r.Prime ∧ r ≠ p}))).2
  obtain ⟨E, hEA, -, hEexp, hEcard⟩ := (mem_elementaryAbelianRanks_subgroup_iff hp).1 hA
  obtain ⟨e⟩ := nonempty_mulEquiv_pi_of_le_of_card hp hEA hEexp hEcard
  have hE : Nonempty (↥E ≃* Multiplicative (Fin 3 → ZMod p)) :=
    ⟨e.trans (MulEquiv.piMultiplicative _).symm⟩
  have hEZ : E ≤ A ⊓ centralizer (A : Set G) :=
    le_inf hEA (hEA.trans (Subgroup.le_centralizer_iff_isMulCommutative.2 hAcomm))
  rw [← constrainedCentralizerCore_eq_pComplCoreIn_centralizer hp hApg hAne]
  exact exists_mem_constrainedCentralizerCore_conj_inv_smul_eq_of_rank_three_le_centre hsolv
    hAbot hAtop hcon hq hqπ hp hEZ hE hQ₁ hQ₂

theorem exists_mem_pComplCoreIn_centralizer_forall_mem_iff_of_rank_three_sylow [Finite G]
    [IsSimpleGroup G] (hGnc : ¬ IsMulCommutative G) (hGodd : Odd (Nat.card G))
    (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable ↥H) (hp : p.Prime) (P : Sylow p G)
    {A : Subgroup G} (hAnormal : (A.subgroupOf (P : Subgroup G)).Normal)
    (hAself : centralizer (A : Set G) ⊓ (P : Subgroup G) = A)
    (hA : 3 ∈ elementaryAbelianRanks p ↥A) (hq : q.Prime) (hqp : q ≠ p)
    {Q₁ Q₂ : Subgroup G} (hQ₁ : Q₁ ∈ maximalNormalizedPSubgroups A q)
    (hQ₂ : Q₂ ∈ maximalNormalizedPSubgroups A q) :
    ∃ k ∈ pComplCoreIn p (centralizer (A : Set G)), ∀ x : G, x ∈ Q₂ ↔ k * x * k⁻¹ ∈ Q₁ := by
  obtain ⟨k, hk, hkeq⟩ := exists_mem_pComplCoreIn_centralizer_conj_inv_smul_eq_of_rank_three_sylow
    hGnc hGodd hsolv hp P hAnormal hAself hA hq hqp hQ₁ hQ₂
  exact ⟨k, hk, fun x => by rw [← hkeq, mem_conj_inv_smul_iff]⟩

end

end CFSG.FeitThompson

