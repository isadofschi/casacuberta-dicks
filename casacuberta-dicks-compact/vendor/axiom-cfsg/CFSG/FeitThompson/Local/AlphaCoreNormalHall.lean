/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AlphaCoreNormalHall.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Solvable
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.SolvableHallExistence
import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.LowRankFittingDerivedNilpotent
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.QuotientFittingLiftPiCore
import CFSG.FeitThompson.Local.SigmaHallInDerivedSubgroup
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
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
public import Mathlib.GroupTheory.Transfer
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

open _root_.Subgroup

section Solvable

variable {L : Type*} [Group L] [Finite L]

theorem elementaryAbelianPRank_fittingRaw_quotient_alphaCore_le_two [Group.IsSolvable L] {p : ℕ}
    (hp : p.Prime) : elementaryAbelianPRank p ↥(fittingRaw (L ⧸ alphaCore L)) ≤ 2 := by
  have h : ∀ A : Subgroup L, ∀ _ : A.Normal, A = piCore (alphaPrimes L) L →
      elementaryAbelianPRank p ↥(fittingRaw (L ⧸ A)) ≤ 2 := by
    intro A _ hAeq
    subst hAeq
    by_cases hpπ : p ∈ alphaPrimes L
    · exact le_trans (Nat.le_of_eq ((elementaryAbelianPRank_eq_zero_iff hp).2
        (not_dvd_natCard_fittingRaw_quotient_piCore _ L hp hpπ))) (Nat.zero_le 2)
    · obtain ⟨J, e, -⟩ := exists_subgroup_mulEquiv_fittingRaw_quotient_piCore (alphaPrimes L) L
      have h1 : elementaryAbelianPRank p ↥(fittingRaw (L ⧸ piCore (alphaPrimes L) L))
          = elementaryAbelianPRank p ↥J :=
        (elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt e).symm
      have h2 := elementaryAbelianPRank_subgroup_le (X := L) hp.one_lt J
      have h3 : elementaryAbelianPRank p L ≤ 2 := by
        by_contra hcon
        exact hpπ (mem_alphaPrimes.2 ⟨hp, by omega⟩)
      omega
  exact h _ (alphaCore_normal L) (alphaCore_eq_piCore L)

theorem isPiSubgroup_compl_fittingRaw_quotient_alphaCore (L : Type*) [Group L] [Finite L] :
    IsPiSubgroup (alphaPrimes L)ᶜ (fittingRaw (L ⧸ alphaCore L)) := by
  have h : ∀ A : Subgroup L, ∀ _ : A.Normal, A = piCore (alphaPrimes L) L →
      IsPiSubgroup (alphaPrimes L)ᶜ (fittingRaw (L ⧸ A)) := by
    intro A _ hAeq
    subst hAeq
    exact isPiSubgroup_compl_fittingRaw_quotient_piCore (alphaPrimes L) L
  exact h _ (alphaCore_normal L) (alphaCore_eq_piCore L)

theorem odd_natCard_quotient_alphaCore (hodd : Odd (Nat.card L)) :
    haveI := alphaCore_normal L
    Odd (Nat.card (L ⧸ alphaCore L)) := by
  have := alphaCore_normal L
  rw [← Subgroup.index_eq_card]
  exact hodd.of_dvd_nat (alphaCore L).index_dvd_card

theorem commutator_quotient_alphaCore_le_fittingRaw [Group.IsSolvable L]
    (hodd : Odd (Nat.card L)) :
    haveI := alphaCore_normal L
    _root_.commutator (L ⧸ alphaCore L) ≤ fittingRaw (L ⧸ alphaCore L) := by
  have := alphaCore_normal L
  exact commutator_le_fittingRaw (odd_natCard_quotient_alphaCore hodd) fun p hp =>
    elementaryAbelianPRank_fittingRaw_quotient_alphaCore_le_two hp

theorem map_mk'_commutator_le_fittingRaw_quotient_alphaCore [Group.IsSolvable L]
    (hodd : Odd (Nat.card L)) :
    haveI := alphaCore_normal L
    (_root_.commutator L).map (QuotientGroup.mk' (alphaCore L))
      ≤ fittingRaw (L ⧸ alphaCore L) := by
  have := alphaCore_normal L
  rw [map_commutator_eq, MonoidHom.range_eq_top.2 (QuotientGroup.mk'_surjective (alphaCore L))]
  exact commutator_quotient_alphaCore_le_fittingRaw hodd

theorem isHallSubgroup_alphaCore_of_forall_le_commutator [Group.IsSolvable L]
    (hodd : Odd (Nat.card L))
    (hcomm : ∀ J : Subgroup L, IsHallSubgroup (alphaPrimes L) J → J ≤ _root_.commutator L) :
    IsHallSubgroup (alphaPrimes L) (alphaCore L) := by
  have hAnorm := alphaCore_normal L
  obtain ⟨J, hJ⟩ := exists_isHallSubgroup (X := L) (alphaPrimes L)
  have hAJ : alphaCore L ≤ J := hJ.le_of_isPiSubgroup (isPiSubgroup_alphaCore L)
  have hmapJ : J.map (QuotientGroup.mk' (alphaCore L)) ≤ fittingRaw (L ⧸ alphaCore L) :=
    le_trans (Subgroup.map_mono (hcomm J hJ))
      (map_mk'_commutator_le_fittingRaw_quotient_alphaCore hodd)
  have h1 : IsPiNumber (alphaPrimes L) (Nat.card (J.map (QuotientGroup.mk' (alphaCore L)))) :=
    hJ.natCard.of_dvd (Subgroup.card_map_dvd J _) Nat.card_pos.ne'
  have h2 : IsPiNumber (alphaPrimes L)ᶜ (Nat.card (J.map (QuotientGroup.mk' (alphaCore L)))) :=
    isPiSubgroup_iff_isPiNumber.1
      ((isPiSubgroup_compl_fittingRaw_quotient_alphaCore L).of_le hmapJ)
  have h3 : J ≤ alphaCore L := by
    have h4 : J.map (QuotientGroup.mk' (alphaCore L)) = ⊥ :=
      Subgroup.card_eq_one.1 (h1.eq_one_of_compl h2 Nat.card_pos.ne')
    rwa [Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk'] at h4
  exact le_antisymm h3 hAJ ▸ hJ

end Solvable

section Local

variable {G : Type*} [Group G] [Finite G] {p : ℕ} {M : Subgroup G}

theorem not_dvd_index_of_mem_sigmaPrimes (hp : p ∈ sigmaPrimes M) : ¬ p ∣ M.index := by
  have hpp := prime_of_mem_sigmaPrimes hp
  have hkey := factorization_eq_of_mem_sigmaPrimes hp
  have hcard : Nat.card ↥M * M.index = Nat.card G := Subgroup.card_mul_index M
  intro hdvd
  have h0 : (Nat.card ↥M).factorization p + M.index.factorization p
      = (Nat.card G).factorization p := by
    rw [← hcard, Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite]
    simp
  rw [hkey] at h0
  have hz : M.index.factorization p = 0 := by omega
  rw [Nat.factorization_eq_zero_iff] at hz
  rcases hz with h | h | h
  · exact h hpp
  · exact h hdvd
  · exact Subgroup.index_ne_zero_of_finite h

theorem isPiNumber_compl_index_alphaPrimes [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) : IsPiNumber (alphaPrimes ↥M)ᶜ M.index :=
  isPiNumber_compl_iff.2 fun _ hq hq' => not_dvd_index_of_mem_sigmaPrimes
    (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hM hq') (Nat.dvd_of_mem_primeFactors hq)

variable [IsSimpleGroup G]

theorem isHallSubgroup_alphaCore (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) :
    IsHallSubgroup (alphaPrimes ↥M) (alphaCore ↥M) :=
  haveI := hsolv M hM.1
  isHallSubgroup_alphaCore_of_forall_le_commutator
    (hodd.of_dvd_nat M.card_subgroup_dvd_card)
    fun _ hJ => le_commutator_of_isHallSubgroup_alphaPrimes hna hodd hsolv hM hJ

theorem isHallSubgroup_map_subtype_alphaCore (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) :
    IsHallSubgroup (alphaPrimes ↥M) ((alphaCore ↥M).map M.subtype) where
  natCard := by
    rw [Subgroup.card_map_of_injective M.subtype_injective]
    exact (isHallSubgroup_alphaCore hna hodd hsolv hM).natCard
  index := by
    rw [Subgroup.index_map_subtype]
    exact (isHallSubgroup_alphaCore hna hodd hsolv hM).index.mul
      (isPiNumber_compl_index_alphaPrimes hna hodd hsolv hM)

theorem alphaCore_le_commutator (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) :
    alphaCore ↥M ≤ _root_.commutator ↥M :=
  haveI := hsolv M hM.1
  le_commutator_of_isHallSubgroup_alphaPrimes hna hodd hsolv hM
    (isHallSubgroup_alphaCore hna hodd hsolv hM)

theorem map_subtype_alphaCore_le_commutator (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) : (alphaCore ↥M).map M.subtype ≤ ⁅M, M⁆ := by
  have := hsolv M hM.1
  refine le_commutator_of_isHallSubgroup_alphaPrimes_subgroupOf hna hodd hsolv hM
    (Subgroup.map_subtype_le _) ?_
  rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective M.subtype_injective]
  exact isHallSubgroup_alphaCore hna hodd hsolv hM

omit [IsSimpleGroup G] in
theorem commutator_quotient_alphaCore_le_fittingRaw_subgroup (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) :
    haveI := alphaCore_normal ↥M
    _root_.commutator (↥M ⧸ alphaCore ↥M) ≤ fittingRaw (↥M ⧸ alphaCore ↥M) :=
  haveI := hsolv M hM.1
  commutator_quotient_alphaCore_le_fittingRaw (hodd.of_dvd_nat M.card_subgroup_dvd_card)

end Local

end

end CFSG.FeitThompson
