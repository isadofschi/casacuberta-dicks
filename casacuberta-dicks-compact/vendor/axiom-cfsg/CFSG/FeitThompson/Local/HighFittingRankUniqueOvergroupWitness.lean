/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/HighFittingRankUniqueOvergroupWitness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.HighRankFittingControlsSylow
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingLargeAbelianUniqueness
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFittingNormalSelfCentralizingAbelian
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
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

variable {G : Type*} [Group G] [Finite G] {p : ℕ} {M : Subgroup G}

theorem exists_isElementaryAbelian_natCard_eq_le_mixedFitting (hp : p.Prime)
    (hrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) :
    ∃ A : Subgroup G, A ≤ mixedFitting M ∧ IsElementaryAbelian p A ∧ Nat.card ↥A = p ^ 3 := by
  obtain ⟨H, hH⟩ := mem_elementaryAbelianRanks.1 ((le_elementaryAbelianPRank_iff hp.one_lt).1 hrank)
  refine ⟨H.map (mixedFitting M).subtype, Subgroup.map_subtype_le _,
    (isElementaryAbelian_of_nonempty_mulEquiv_pi hH).map _, ?_⟩
  rw [← Nat.card_congr
    (Subgroup.equivMapOfInjective H _ (mixedFitting M).subtype_injective).toEquiv]
  exact natCard_eq_pow_of_nonempty_mulEquiv_pi hH

theorem odd_of_three_le_elementaryAbelianPRank_mixedFitting (hp : p.Prime)
    (hodd : Odd (Nat.card G)) (hrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) :
    Odd p := by
  obtain ⟨A, -, -, hAcard⟩ :=
    exists_isElementaryAbelian_natCard_eq_le_mixedFitting (M := M) hp hrank
  have hdvd : p ∣ Nat.card G :=
    (hAcard ▸ dvd_pow_self p three_ne_zero).trans A.card_subgroup_dvd_card
  refine hp.odd_of_ne_two ?_
  rintro rfl
  exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 hdvd)

theorem mixedFitting_le_map_sylow [Group.IsSolvable ↥M] (hp : p.Prime)
    (hFp : IsPGroup p ↥(mixedFitting M)) (S : Sylow p ↥M) :
    mixedFitting M ≤ (S : Subgroup ↥M).map M.subtype := by
  rw [mixedFitting_eq]
  exact Subgroup.map_mono ((le_pCore hp (fittingRaw_normal ↥M)
    (isPGroup_fittingRaw_of_isPGroup_mixedFitting hFp)).trans (pCore_le_sylow hp S))

theorem exists_bot_lt_isUniqueMaximalOvergroup_of_not_isPGroup [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime)
    (hrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M))
    (hnp : ¬ IsPGroup p ↥(mixedFitting M)) :
    ∃ X : Subgroup G, ⊥ < X ∧ X ≤ mixedFitting M ∧ IsUniqueMaximalOvergroup X M := by
  obtain ⟨A, hAF, hAea, hAcard⟩ :=
    exists_isElementaryAbelian_natCard_eq_le_mixedFitting (M := M) hp hrank
  have hArank : 3 ≤ elementaryAbelianPRank p ↥A := hAea.le_elementaryAbelianPRank hp hAcard le_rfl
  have hAne : A ≠ ⊥ := ne_bot_of_le_elementaryAbelianPRank hp.one_lt three_ne_zero hArank
  have hAle : A ≤ mixedFittingCentralizer M A := by
    rw [mixedFittingCentralizer_eq]
    exact le_inf hAF (hAea.le_centralizer le_rfl)
  exact ⟨mixedFittingCentralizer M A, bot_lt_iff_ne_bot.2 fun hbot =>
      hAne (le_bot_iff.1 (hbot ▸ hAle)), mixedFittingCentralizer_le M A,
    isUniqueMaximalOvergroup_mixedFittingCentralizer hna hodd hsolv hM hp hAea hAF hArank hnp⟩

theorem exists_bot_lt_isUniqueMaximalOvergroup_of_isPGroup [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime)
    (hrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M))
    (hFp : IsPGroup p ↥(mixedFitting M)) :
    ∃ X : Subgroup G, ⊥ < X ∧ X ≤ mixedFitting M ∧ IsUniqueMaximalOvergroup X M := by
  have hfp := Fact.mk hp
  have hMsolv := hsolv M hM.1
  obtain ⟨S⟩ := (inferInstance : Nonempty (Sylow p ↥M))
  set P : Subgroup G := (S : Subgroup ↥M).map M.subtype with hPdef
  have hPM : P ≤ M := Subgroup.map_subtype_le _
  have hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p := by
    rw [hPdef, ← Nat.card_congr
      (Subgroup.equivMapOfInjective _ _ M.subtype_injective).toEquiv, S.card_eq_multiplicity]
  have hPp : IsPGroup p ↥P := IsPGroup.of_card hPcard
  have hPrank : 3 ≤ elementaryAbelianPRank p ↥P :=
    hrank.trans (elementaryAbelianPRank_le_of_le hp.one_lt (mixedFitting_le_map_sylow hp hFp S))
  obtain ⟨A, hAn, hAcomm, hArank, hAcent⟩ :=
    exists_abelian_normal_centralizer_eq_of_three_le_elementaryAbelianPRank_of_isPGroup hp
      (odd_of_three_le_elementaryAbelianPRank_mixedFitting (M := M) hp hodd hrank) hPp hPrank
  set B : Subgroup G := A.map P.subtype with hBdef
  have hBP : B ≤ P := Subgroup.map_subtype_le _
  have hBA : B.subgroupOf P = A := by
    rw [hBdef, Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective P.subtype_injective]
  have hBnormal : (B.subgroupOf P).Normal := hBA ▸ hAn
  have hBcomm : IsMulCommutative ↥B := by rw [hBdef]; infer_instance
  have hBcent : P ⊓ centralizer (B : Set G) = B :=
    (centralizer_subgroupOf_eq_iff hBP).1 (by rw [hBA]; exact hAcent)
  have hBrank : 3 ≤ elementaryAbelianPRank p ↥B :=
    hArank.trans_eq (elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt
      (Subgroup.equivMapOfInjective A _ P.subtype_injective))
  refine ⟨B, bot_lt_iff_ne_bot.2
      (ne_bot_of_le_elementaryAbelianPRank hp.one_lt three_ne_zero hBrank), ?_, ?_⟩
  · exact le_mixedFitting_of_isPGroup_mixedFitting_of_rank_three hodd hsolv hM hp hFp hrank hPM
      hPcard hBP hBnormal hBcomm hBcent hBrank
  · exact isUniqueMaximalOvergroup_of_isPGroup_mixedFitting_of_rank_three hna hodd hsolv hM hp hFp
      hrank hPM hPcard hBP hBnormal hBcomm hBcent hBrank

theorem exists_bot_lt_isUniqueMaximalOvergroup_le_mixedFitting [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime)
    (hrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) :
    ∃ X : Subgroup G, ⊥ < X ∧ X ≤ mixedFitting M ∧ IsUniqueMaximalOvergroup X M := by
  by_cases hFp : IsPGroup p ↥(mixedFitting M)
  · exact exists_bot_lt_isUniqueMaximalOvergroup_of_isPGroup hna hodd hsolv hM hp hrank hFp
  · exact exists_bot_lt_isUniqueMaximalOvergroup_of_not_isPGroup hna hodd hsolv hM hp hrank hFp

theorem exists_bot_lt_isUniqueMaximalOvergroup_le_mixedFitting_of_exists_prime [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K) (hM : IsCoatom M)
    (hrank : ∃ q : ℕ, q.Prime ∧ 3 ≤ elementaryAbelianPRank q ↥(mixedFitting M)) :
    ∃ X : Subgroup G, ⊥ < X ∧ X ≤ mixedFitting M ∧ IsUniqueMaximalOvergroup X M := by
  obtain ⟨q, hq, hqrank⟩ := hrank
  exact exists_bot_lt_isUniqueMaximalOvergroup_le_mixedFitting hna hodd hsolv hM hq hqrank

end

end CFSG.FeitThompson
