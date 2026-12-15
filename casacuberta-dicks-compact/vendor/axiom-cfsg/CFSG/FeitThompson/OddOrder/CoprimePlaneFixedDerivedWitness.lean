/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/CoprimePlaneFixedDerivedWitness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Foundations.SolvablePerfectTrivial
public import CFSG.FeitThompson.Local.CoprimePlaneGeneratesSolvableGroup
import CFSG.FeitThompson.Local.SubgroupIndicatorElementaryPlane
public import CFSG.FeitThompson.Representations.CoprimePrimeAutFixedConjugacyClasses
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.GroupTheory.Nilpotent

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {p : ℕ} {A K : Type*} [Group A] [Group K]

theorem exists_ne_one_autFixedSubgroup_not_le_commutator (hp : p.Prime)
    (hcard : Nat.card A = p ^ 2) (hexp : ∀ a : A, a ^ p = 1) [Finite K] [Group.IsSolvable K]
    [Nontrivial K] (ρ : A →* MulAut K) (hpK : ¬ p ∣ Nat.card K) :
    ∃ a : A, a ≠ 1 ∧ ¬ autFixedSubgroup (ρ a) ≤ _root_.commutator K := by
  by_contra h
  simp only [not_exists, not_and, not_not] at h
  have htop : (⊤ : Subgroup K) ≤ _root_.commutator K := by
    rw [← iSup_autFixedSubgroup_eq_top hp hcard hexp ρ hpK]
    exact iSup₂_le h
  exact not_subsingleton K
    (subsingleton_of_isSolvable_of_commutator_eq_top K (top_le_iff.mp htop))

theorem exists_ne_one_exists_apply_eq_self_not_mem_commutator (hp : p.Prime)
    (hcard : Nat.card A = p ^ 2) (hexp : ∀ a : A, a ^ p = 1) [Finite K] [Group.IsSolvable K]
    [Nontrivial K] (ρ : A →* MulAut K) (hpK : ¬ p ∣ Nat.card K) :
    ∃ a : A, a ≠ 1 ∧ ∃ x : K, ρ a x = x ∧ x ∉ _root_.commutator K := by
  obtain ⟨a, ha, hnot⟩ :=
    exists_ne_one_autFixedSubgroup_not_le_commutator hp hcard hexp ρ hpK
  obtain ⟨x, hx, hxc⟩ := IsConcreteLE.not_le_iff_exists.mp hnot
  exact ⟨a, ha, x, mem_autFixedSubgroup.mp hx, hxc⟩

theorem exists_ne_one_autFixedSubgroup_not_le_commutator_of_mulEquiv
    (e : A ≃* Multiplicative (ZMod p × ZMod p)) (hp : p.Prime) [Finite K] [Group.IsSolvable K]
    [Nontrivial K] (ρ : A →* MulAut K) (hpK : ¬ p ∣ Nat.card K) :
    ∃ a : A, a ≠ 1 ∧ ¬ autFixedSubgroup (ρ a) ≤ _root_.commutator K :=
  exists_ne_one_autFixedSubgroup_not_le_commutator hp (card_eq_sq_of_mulEquiv e hp)
    (pow_eq_one_of_mulEquiv e hp) ρ hpK

end CFSG.FeitThompson
