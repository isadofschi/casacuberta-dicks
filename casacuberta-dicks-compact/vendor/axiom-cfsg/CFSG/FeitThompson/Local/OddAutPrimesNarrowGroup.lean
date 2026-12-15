/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OddAutPrimesNarrowGroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Local.FixedLineCharacteristicChainPrimeFactors
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.HighRankMaximalPlaneCommutatorPrimePower
public import CFSG.FeitThompson.Local.NondefiningOddPrimesBelowDefining
public import CFSG.FeitThompson.Local.OddRankTwoAutomorphismDerivedPrimePower
public import CFSG.FeitThompson.Local.RankTwoAutomorphismLinearQuotient
public import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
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
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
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
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {p q n : ℕ} {P : Type*} [Group P]

theorem maximal_isMulCommutative_pow_eq_one_of_maximal_isElementaryAbelianSubgroup
    {E : Subgroup P} (h : Maximal (IsElementaryAbelianSubgroup p) E) :
    Maximal (fun A : Subgroup P => IsMulCommutative ↥A ∧ ∀ x ∈ A, x ^ p = 1) E :=
  ⟨⟨h.prop.isMulCommutative, h.prop.pow_eq_one⟩,
    fun _ hB hle => h.le_of_ge (isElementaryAbelianSubgroup_iff.2 hB) hle⟩

theorem isPGroup_commutator_subgroup_of_odd_aut_of_isPNarrow [Finite P] (hp : p.Prime)
    (hodd : Odd p) (hP : IsPGroup p P) (hnarrow : IsPNarrow p P) {A : Subgroup (MulAut P)}
    (hA : Odd (Nat.card ↥A)) : IsPGroup p ↥(⁅A, A⁆ : Subgroup (MulAut P)) := by
  rcases le_or_gt (elementaryAbelianPRank p P) 2 with hrank | hrank
  · exact isPGroup_commutator_subgroup_of_odd_aut_of_elementaryAbelianPRank_le_two hp hodd hP
      hrank hA
  · obtain ⟨E, hE, hplane⟩ := ((isPNarrow_iff p P).1 hnarrow).resolve_left (by omega)
    exact isPGroup_commutator_of_maximal_plane hp hodd hP
      (maximal_isMulCommutative_pow_eq_one_of_maximal_isElementaryAbelianSubgroup hE) hplane
      (by omega) A

theorem isPGroup_commutator_of_odd_aut_of_isPNarrow [Finite P] (hp : p.Prime)
    (hodd : Odd p) (hP : IsPGroup p P) (hnarrow : IsPNarrow p P) {A : Subgroup (MulAut P)}
    (hA : Odd (Nat.card ↥A)) : IsPGroup p ↥(_root_.commutator ↥A) := by
  have h := isPGroup_commutator_subgroup_of_odd_aut_of_isPNarrow hp hodd hP hnarrow hA
  rw [← Subgroup.map_subtype_commutator] at h
  exact h.of_equiv
    (((_root_.commutator ↥A).equivMapOfInjective A.subtype A.subtype_injective).symm)

theorem prime_lt_of_dvd_natCard_of_odd_aut_of_isPNarrow [Finite P] (hp : p.Prime)
    (hodd : Odd p) (hP : IsPGroup p P) (hnarrow : IsPNarrow p P) {A : Subgroup (MulAut P)}
    (hA : Odd (Nat.card ↥A)) (hq : q.Prime) (hqp : q ≠ p) (hqA : q ∣ Nat.card ↥A) : q < p := by
  have hp3 : 3 ≤ p := by
    obtain ⟨k, hk⟩ := hodd
    have := hp.two_le
    omega
  rcases le_or_gt (elementaryAbelianPRank p P) 2 with hrank | hrank
  · exact prime_lt_of_dvd_card_of_odd_of_elementaryAbelianPRank_le_two hp hodd hP hrank hA hq hqp
      hqA
  · obtain ⟨E, hE, hplane⟩ := ((isPNarrow_iff p P).1 hnarrow).resolve_left (by omega)
    have h := prime_dvd_sub_one_of_dvd_natCard_of_maximal_plane hp hodd hP
      (maximal_isMulCommutative_pow_eq_one_of_maximal_isElementaryAbelianSubgroup hE) hplane
      (by omega) hq hqp hqA
    have := Nat.le_of_dvd (by omega) h
    omega

theorem commutator_isPGroup_and_prime_lt_of_odd_aut_of_isPNarrow [Finite P] (hp : p.Prime)
    (hodd : Odd p) (hP : IsPGroup p P) (hnarrow : IsPNarrow p P) {A : Subgroup (MulAut P)}
    (hA : Odd (Nat.card ↥A)) :
    IsPGroup p ↥(⁅A, A⁆ : Subgroup (MulAut P)) ∧
      ∀ q : ℕ, q.Prime → q ≠ p → q ∣ Nat.card ↥A → q < p :=
  ⟨isPGroup_commutator_subgroup_of_odd_aut_of_isPNarrow hp hodd hP hnarrow hA,
    fun _ hq hqp hqA =>
      prime_lt_of_dvd_natCard_of_odd_aut_of_isPNarrow hp hodd hP hnarrow hA hq hqp hqA⟩

theorem commutator_isPGroup_and_prime_lt_of_odd_aut_of_card_eq_pow (hp : p.Prime) (hodd : Odd p)
    (hcard : Nat.card P = p ^ n) (hnarrow : IsPNarrow p P) {A : Subgroup (MulAut P)}
    (hA : Odd (Nat.card ↥A)) :
    (∃ a : ℕ, Nat.card ↥(⁅A, A⁆ : Subgroup (MulAut P)) = p ^ a) ∧
      ∀ q : ℕ, q.Prime → q ≠ p → q ∣ Nat.card ↥A → q < p := by
  have := Fact.mk hp
  have : Finite P := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero _ hp.pos.ne')
  obtain ⟨h1, h2⟩ := commutator_isPGroup_and_prime_lt_of_odd_aut_of_isPNarrow hp hodd
    (IsPGroup.of_card hcard) hnarrow hA
  exact ⟨IsPGroup.iff_card.1 h1, h2⟩

end

end CFSG.FeitThompson
