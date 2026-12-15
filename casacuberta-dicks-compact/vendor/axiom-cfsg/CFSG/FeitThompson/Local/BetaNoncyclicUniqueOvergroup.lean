/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/BetaNoncyclicUniqueOvergroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
import CFSG.FeitThompson.Local.MetacyclicOddGroupUniqueTorsionPlane
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PlaneRankThreeCentralizerUniqueness
import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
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
public import Mathlib.GroupTheory.Solvable

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {p : ℕ} {R : Subgroup G}

theorem ne_bot_of_not_isCyclic (hnc : ¬ IsCyclic ↥R) : R ≠ ⊥ := by
  rintro rfl
  exact hnc isCyclic_of_subsingleton

theorem lt_top_of_not_isCyclic_of_mem_betaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hp : p ∈ betaPrimes G) (hRp : IsPGroup p ↥R)
    (hnc : ¬ IsCyclic ↥R) : R < ⊤ :=
  lt_top_of_isPGroup hna (prime_of_mem_betaPrimes hp) (ne_bot_of_not_isCyclic hnc) hRp

theorem exists_isUniqueMaximalOvergroup_of_not_isCyclic_of_mem_betaPrimes [Finite G]
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X) (hp : p ∈ betaPrimes G)
    (hRp : IsPGroup p ↥R) (hnc : ¬ IsCyclic ↥R) :
    ∃ M : Subgroup G, IsUniqueMaximalOvergroup R M := by
  have hpp : p.Prime := prime_of_mem_betaPrimes hp
  have := Fact.mk hpp
  have hoddp : Odd p := hodd.of_dvd_nat (dvd_card_of_mem_betaPrimes hp)
  obtain ⟨E, hEcard, hEexp⟩ := exists_natCard_eq_prime_sq_forall_pow_eq_one hpp hoddp hRp hnc
  set A : Subgroup G := E.map R.subtype with hAdef
  have hAR : A ≤ R := Subgroup.map_subtype_le E
  have hAcard : Nat.card ↥A = p ^ 2 := by
    rw [hAdef, Subgroup.card_map_of_injective R.subtype_injective, hEcard]
  have hAexp : ∀ x ∈ A, x ^ p = 1 := by
    rintro x ⟨e, he, rfl⟩
    rw [← map_pow, hEexp e he, map_one]
  have hAea : IsElementaryAbelian p A :=
    isElementaryAbelian_iff.2
      ⟨IsPGroup.isMulCommutative_of_card_eq_prime_sq (p := p) hAcard, hAexp⟩
  obtain ⟨P, hRP⟩ := hRp.exists_le_sylow
  have hAP : A ≤ (P : Subgroup G) := hAR.trans hRP
  have hnarrow := not_isPNarrow_of_mem_betaPrimes hp P
  have hAsub : IsElementaryAbelianSubgroup p (A.subgroupOf (P : Subgroup G)) :=
    (isElementaryAbelian_iff_isElementaryAbelianSubgroup.1 hAea).comap
      (P : Subgroup G).subtype_injective
  have hAsubcard : Nat.card ↥(A.subgroupOf (P : Subgroup G)) = p ^ 2 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAP).toEquiv, hAcard]
  obtain ⟨B, hAB, hBmax⟩ := exists_maximal_isElementaryAbelianSubgroup_ge hAsub
  have hBne : B ≠ A.subgroupOf (P : Subgroup G) := fun h =>
    hnarrow (isPNarrow_of_maximal_card_eq (h ▸ hBmax) hAsubcard)
  have hcardlt : Nat.card ↥(A.subgroupOf (P : Subgroup G)) < Nat.card ↥B := by
    by_contra h
    exact hBne (Subgroup.eq_of_le_of_card_ge hAB (not_lt.1 h)).symm
  obtain ⟨d, hd⟩ := hBmax.prop.isPGroup.exists_card_eq
  have hd3 : 3 ≤ d := by
    rw [hAsubcard, hd] at hcardlt
    have := (Nat.pow_lt_pow_iff_right hpp.one_lt).1 hcardlt
    omega
  have hB'ea : IsElementaryAbelianSubgroup p (B.map (P : Subgroup G).subtype) := hBmax.prop.map _
  have hB'card : Nat.card ↥(B.map (P : Subgroup G).subtype) = p ^ d := by
    rw [Subgroup.card_map_of_injective (P : Subgroup G).subtype_injective, hd]
  have hAB' : A ≤ B.map (P : Subgroup G).subtype := fun x hx =>
    ⟨⟨x, hAP hx⟩, hAB (Subgroup.mem_subgroupOf.2 hx), rfl⟩
  have hB'cent : B.map (P : Subgroup G).subtype ≤ centralizer (A : Set G) := fun b hb =>
    mem_centralizer_iff.2 fun a ha => hB'ea.mul_comm a (hAB' ha) b hb
  have hrank : 3 ≤ elementaryAbelianPRank p ↥(centralizer (A : Set G)) :=
    le_trans hd3 ((isElementaryAbelian_iff_isElementaryAbelianSubgroup.2
      hB'ea).le_elementaryAbelianPRank hpp hB'card hB'cent)
  obtain ⟨M, hM⟩ :=
    exists_isUniqueMaximalOvergroup_of_plane_of_three_le_elementaryAbelianPRank_centralizer
      hpp hpp hna hodd hsolv hAea hAcard hrank
  exact ⟨M, hM.mono hAR (lt_top_of_not_isCyclic_of_mem_betaPrimes hna hp hRp hnc).ne⟩

theorem existsUnique_isCoatom_ge_of_not_isCyclic_of_mem_betaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X) (hp : p ∈ betaPrimes G)
    (hRp : IsPGroup p ↥R) (hnc : ¬ IsCyclic ↥R) : ∃! M : Subgroup G, IsCoatom M ∧ R ≤ M := by
  obtain ⟨M, hM⟩ := exists_isUniqueMaximalOvergroup_of_not_isCyclic_of_mem_betaPrimes
    hna hodd hsolv hp hRp hnc
  exact ⟨M, ⟨hM.isCoatom, hM.le⟩, fun N hN => hM.eq_of_isCoatom hN.1 hN.2⟩

end

end CFSG.FeitThompson
