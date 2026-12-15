/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/OddLinearGroupsDimTwoPrimeField.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.GroupTheory.Sylow
import CFSG.FeitThompson.Representations.OddLinearGroupsDimTwo
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open Matrix _root_.Subgroup

variable {p : ℕ}

theorem exists_cyclic_normal_sylow_of_odd_prime_field (hp : p.Prime)
    {G : Subgroup (GL (Fin 2) (ZMod p))} (hGodd : Odd (Nat.card G)) :
    ∃ P : Sylow p G, (P : Subgroup G).Normal ∧ IsCyclic (P : Subgroup G) ∧
      (Nat.card (P : Subgroup G) = 1 ∨ Nat.card (P : Subgroup G) = p) ∧
      _root_.commutator G ≤ (P : Subgroup G) := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨P, hnorm, -, hcomm, hdvd, -⟩ :=
    exists_normal_abelian_sylow_of_odd (k := ZMod p) (p := p) hp hGodd
  rw [Nat.card_zmod] at hdvd
  exact ⟨P, hnorm, isCyclic_of_card_dvd_prime hdvd, (Nat.dvd_prime hp).mp hdvd, hcomm⟩

theorem isMulCommutative_of_odd_of_not_dvd_prime_field (hp : p.Prime)
    {G : Subgroup (GL (Fin 2) (ZMod p))} (hGodd : Odd (Nat.card G))
    (hnd : ¬ p ∣ Nat.card G) : IsMulCommutative G :=
  have : Fact p.Prime := ⟨hp⟩
  isMulCommutative_of_odd_of_not_dvd (p := p) hp hGodd hnd

theorem card_sylow_eq_and_commutator_le_of_dvd (hp : p.Prime)
    {G : Subgroup (GL (Fin 2) (ZMod p))} (hGodd : Odd (Nat.card G))
    (hdvd : p ∣ Nat.card G) (P : Sylow p G) :
    Nat.card (P : Subgroup G) = p ∧ _root_.commutator G ≤ (P : Subgroup G) := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨Q, hnorm, -, hQcard, hcomm⟩ := exists_cyclic_normal_sylow_of_odd_prime_field hp hGodd
  have hQ : Nat.card (Q : Subgroup G) = p := by
    refine hQcard.resolve_left fun h1 => ?_
    rw [Q.card_eq_multiplicity, Nat.pow_eq_one] at h1
    have hpos := hp.factorization_pos_of_dvd Nat.card_pos.ne' hdvd
    rcases h1 with h1 | h1
    · exact hp.ne_one h1
    · omega
  have hPQ : P = Q := Subsingleton.elim (h := (Q.unique_of_normal hnorm).instSubsingleton) P Q
  rw [hPQ]
  exact ⟨hQ, hcomm⟩

theorem sylow_normal_of_odd_prime_field (hp : p.Prime)
    {G : Subgroup (GL (Fin 2) (ZMod p))} (hGodd : Odd (Nat.card G)) (P : Sylow p G) :
    (P : Subgroup G).Normal := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨Q, hnorm, -, -, -⟩ := exists_cyclic_normal_sylow_of_odd_prime_field hp hGodd
  have hPQ : P = Q := Subsingleton.elim (h := (Q.unique_of_normal hnorm).instSubsingleton) P Q
  rw [hPQ]
  exact hnorm

theorem isCyclic_sylow_of_odd_prime_field (hp : p.Prime)
    {G : Subgroup (GL (Fin 2) (ZMod p))} (hGodd : Odd (Nat.card G)) (P : Sylow p G) :
    IsCyclic (P : Subgroup G) := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨Q, hnorm, hcyc, -, -⟩ := exists_cyclic_normal_sylow_of_odd_prime_field hp hGodd
  have hPQ : P = Q := Subsingleton.elim (h := (Q.unique_of_normal hnorm).instSubsingleton) P Q
  rw [hPQ]
  exact hcyc

end

end CFSG.FeitThompson
