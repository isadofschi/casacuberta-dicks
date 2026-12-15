/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NoSigmaKappaPrimesRankTwoPrimes.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.OddNoncyclicNormalPlane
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Ring.RingNF
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.Complex.Order
import Mathlib.CategoryTheory.Category.Init
import Mathlib.Order.CompletePartialOrder
import Mathlib.Tactic.ContinuousFunctionalCalculus
import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {M X : Subgroup G} {q : ℕ}

theorem mem_tauTwoPrimes_of_dvd_natCard [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) (hXM : X ≤ M)
    (hX : ∀ r ∈ (Nat.card X).primeFactors, r ∉ sigmaPrimes M ∪ kappaPrimes M)
    (hC : sigmaCore M ⊓ centralizer (X : Set G) ≠ ⊥)
    (hq : q.Prime) (hqX : q ∣ Nat.card X) : q ∈ tauTwoPrimes M := by
  have := Fact.mk hq
  have hqmem : q ∈ (Nat.card X).primeFactors :=
    Nat.mem_primeFactors.2 ⟨hq, hqX, Nat.card_pos.ne'⟩
  have hqσ : q ∉ sigmaPrimes M := fun h => hX q hqmem (Or.inl h)
  have hqκ : q ∉ kappaPrimes M := fun h => hX q hqmem (Or.inr h)
  have hqM : q ∣ Nat.card M := hqX.trans (Subgroup.card_dvd_of_le hXM)
  have hle2 : elementaryAbelianPRank q ↥M ≤ 2 := by
    by_contra h
    exact hqσ (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hM (mem_alphaPrimes.2 ⟨hq, by omega⟩))
  have hge1 : 1 ≤ elementaryAbelianPRank q ↥M := (one_le_elementaryAbelianPRank_iff hq).2 hqM
  refine mem_tauTwoPrimes_iff.2 ⟨hq, hqσ, ?_⟩
  by_contra hne
  have hr1 : elementaryAbelianPRank q ↥M = 1 := by omega
  have hqodd : Odd q := by
    refine hq.odd_of_ne_two fun h => ?_
    subst h
    have h2 : (2 : ℕ) ∣ Nat.card G := hqM.trans (Subgroup.card_subgroup_dvd_card M)
    have h3 : Nat.card G % 2 = 1 := Nat.odd_iff.1 hodd
    omega
  obtain ⟨x₀, hx₀⟩ := exists_prime_orderOf_dvd_card' (G := ↥X) q hqX
  have hxX : (x₀ : G) ∈ X := x₀.2
  have hxorder : orderOf (x₀ : G) = q := (Subgroup.orderOf_coe x₀).trans hx₀
  have hx1 : (x₀ : G) ≠ 1 := fun h => hq.ne_one (by rw [← hxorder, h, orderOf_one])
  set xM : ↥M := ⟨(x₀ : G), hXM hxX⟩ with hxM
  have hordM : orderOf xM = q := (Subgroup.orderOf_coe xM).symm.trans hxorder
  have hpg : IsPGroup q (Subgroup.zpowers xM) :=
    IsPGroup.of_card (by rw [Nat.card_zpowers, hordM, pow_one])
  obtain ⟨S, hS⟩ := hpg.exists_le_sylow
  have hxS : xM ∈ (S : Subgroup ↥M) := hS (Subgroup.mem_zpowers xM)
  have hcyc : IsCyclic ((S : Subgroup ↥M).map M.subtype : Subgroup G) := by
    rw [isCyclic_map_subtype_iff]
    by_contra hnc
    have h2 := two_le_elementaryAbelianPRank_of_not_isCyclic hq hqodd S.isPGroup hnc
    have h3 := elementaryAbelianPRank_subgroup_le (X := ↥M) hq.one_lt (S : Subgroup ↥M)
    omega
  have hcent : sigmaCore M ⊓ centralizer ({(x₀ : G)} : Set G) ≠ ⊥ :=
    ne_bot_of_le_ne_bot hC
      (inf_le_inf_left _ (Subgroup.centralizer_le (Set.singleton_subset_iff.2 hxX)))
  exact hqκ (mem_kappaPrimes_iff.2 ⟨hq, hqM, hqσ, S, hcyc,
    (x₀ : G), Subgroup.mem_map_of_mem _ hxS, hx1, hcent⟩)

theorem primeFactors_subset_tauTwoPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) (hXM : X ≤ M)
    (hX : ∀ r ∈ (Nat.card X).primeFactors, r ∉ sigmaPrimes M ∪ kappaPrimes M)
    (hC : sigmaCore M ⊓ centralizer (X : Set G) ≠ ⊥) :
    ↑(Nat.card X).primeFactors ⊆ tauTwoPrimes M := fun _ hr =>
  mem_tauTwoPrimes_of_dvd_natCard hna hodd hsolv hM hXM hX hC
    (Nat.prime_of_mem_primeFactors hr) (Nat.dvd_of_mem_primeFactors hr)

theorem primeFactors_subset_tauTwoPrimes_of_isPiSubgroup [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) (hXM : X ≤ M)
    (hX : IsPiSubgroup (sigmaPrimes M ∪ kappaPrimes M)ᶜ X)
    (hC : sigmaCore M ⊓ centralizer (X : Set G) ≠ ⊥) :
    ↑(Nat.card X).primeFactors ⊆ tauTwoPrimes M :=
  primeFactors_subset_tauTwoPrimes hna hodd hsolv hM hXM (isPiSubgroup_iff.1 hX) hC

end

end CFSG.FeitThompson
