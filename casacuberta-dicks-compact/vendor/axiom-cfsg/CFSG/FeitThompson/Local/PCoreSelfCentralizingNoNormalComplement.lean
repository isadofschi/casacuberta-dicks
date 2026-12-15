/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PCoreSelfCentralizingNoNormalComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Solvable
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Foundations.FittingContainsCentralizerSolvable
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {X : Type*} [Group X] [Finite X] {p : ℕ}

theorem pCore_eq_bot_of_pComplCore_eq_bot (h : pComplCore p X = ⊥) {q : ℕ} (hq : q.Prime)
    (hqp : q ≠ p) : pCore q X = ⊥ := by
  refine le_bot_iff.1 (h ▸ le_pComplCore (pCore_normal q X) ?_)
  intro hpmem
  obtain ⟨n, hn⟩ := exists_card_pCore_eq_pow hq X
  rw [hn] at hpmem
  have hpp := Nat.prime_of_mem_primeFactors hpmem
  exact hqp ((Nat.prime_dvd_prime_iff_eq hpp hq).1
    (hpp.dvd_of_dvd_pow (Nat.dvd_of_mem_primeFactors hpmem))).symm

theorem fittingRaw_eq_pCore_of_pComplCore_eq_bot (hp : p.Prime) (h : pComplCore p X = ⊥) :
    fittingRaw X = pCore p X := by
  rw [fittingRaw_eq_iSup_pCore]
  refine le_antisymm (iSup₂_le fun q hq => ?_)
    (le_iSup₂ (f := fun q (_ : q ∈ {q : ℕ | q.Prime}) => pCore q X) p hp)
  by_cases hqp : q = p
  · exact hqp ▸ le_rfl
  · rw [pCore_eq_bot_of_pComplCore_eq_bot h hq hqp]
    exact bot_le

theorem centralizer_pCore_le_pCore [Group.IsSolvable X] (hp : p.Prime) (h : pComplCore p X = ⊥) :
    centralizer (pCore p X : Set X) ≤ pCore p X := by
  rw [← fittingRaw_eq_pCore_of_pComplCore_eq_bot hp h]
  exact centralizer_fittingRaw_le_fittingRaw X

theorem pCore_ne_bot_of_pComplCore_eq_bot [Nontrivial X] [Group.IsSolvable X] (hp : p.Prime)
    (h : pComplCore p X = ⊥) : pCore p X ≠ ⊥ := by
  intro hbot
  have hbot' : centralizer ((⊥ : Subgroup X) : Set X) = ⊤ := by simp
  have hle := centralizer_pCore_le_pCore hp h
  rw [hbot, hbot'] at hle
  exact (bot_lt_top (α := Subgroup X)).ne (top_le_iff.1 hle)

theorem pCore_self_centralizing_of_pComplCore_eq_bot [Nontrivial X] [Group.IsSolvable X]
    (hp : p.Prime) (h : pComplCore p X = ⊥) :
    fittingRaw X = pCore p X ∧ pCore p X ≠ ⊥ ∧
      centralizer (pCore p X : Set X) ≤ pCore p X :=
  ⟨fittingRaw_eq_pCore_of_pComplCore_eq_bot hp h, pCore_ne_bot_of_pComplCore_eq_bot hp h,
    centralizer_pCore_le_pCore hp h⟩

end

end CFSG.FeitThompson
