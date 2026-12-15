/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PComplCoreSupPuigCenterNormal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
import CFSG.FeitThompson.Local.LowRankSmallestPrimeHallReduction
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PiCoreQuotientPiCore
import CFSG.FeitThompson.Local.PuigCenterNormalTrivialPComplCore
import CFSG.FeitThompson.Local.PuigSeriesIsomorphismInvariance
import CFSG.FeitThompson.Local.SylowPuigCentralizerExtension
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
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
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
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Sylow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup QuotientGroup Pointwise

variable {G : Type*} [Group G] {p : ℕ}

private theorem map_puigCenter_subtype_of_equiv {X Y : Type*} [Group X] [Group Y] {A : Subgroup X}
    {B : Subgroup Y} (f : X →* Y) (e : A ≃* B) (he : ∀ a : A, ((e a : Y)) = f (a : X)) :
    (puigCenter B).map B.subtype = ((puigCenter A).map A.subtype).map f := by
  rw [← puigCenter_map e, Subgroup.map_map, Subgroup.map_map]
  congr 1
  exact MonoidHom.ext fun a => he a

theorem map_puigCenter_sylow_mk'_pComplCore [Finite G] (hp : p.Prime) (S : Sylow p G) :
    (puigCenter ↥(((S : Subgroup G) ⊔ pComplCore p G).map (mk' (pComplCore p G)))).map
        (((S : Subgroup G) ⊔ pComplCore p G).map (mk' (pComplCore p G))).subtype
      = ((puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype).map
          (mk' (pComplCore p G)) := by
  have := Fact.mk hp
  have hcop : p.Coprime (Nat.card (pComplCore p G)) :=
    hp.coprime_iff_not_dvd.2 (not_dvd_natCard_pComplCore hp G)
  exact map_puigCenter_subtype_of_equiv (mk' (pComplCore p G))
    (equivMapSup hp hcop S.card_eq_multiplicity) fun a =>
      coe_equivMapSup_apply hp hcop S.card_eq_multiplicity a

theorem normal_pComplCore_sup_map_puigCenter_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) (S : Sylow p G) :
    (pComplCore p G ⊔ (puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype).Normal := by
  have := Fact.mk hp
  set D : Subgroup G := pComplCore p G with hD
  set K : Subgroup G := (puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype
  by_cases hdvd : p ∣ Nat.card G
  ·
    have hpodd : Odd p := Odd.of_dvd_nat hGodd hdvd
    have hcop : p.Coprime (Nat.card D) :=
      hp.coprime_iff_not_dvd.2 (not_dvd_natCard_pComplCore hp G)
    set Sbar : Sylow p (G ⧸ D) :=
      Sylow.ofCard (((S : Subgroup G) ⊔ D).map (mk' D))
        (natCard_map_sup_mk'_eq_pow_factorization hp hcop S.card_eq_multiplicity) with hSbar
    have hSbarcoe : (Sbar : Subgroup (G ⧸ D)) = ((S : Subgroup G) ⊔ D).map (mk' D) :=
      Sylow.coe_ofCard _ _
    have hQodd : Odd (Nat.card (G ⧸ D)) := Odd.of_dvd_nat hGodd (card_quotient_dvd_card D)
    have hQ' : pComplCore p (G ⧸ D) = ⊥ := pComplCore_quotient_pComplCore p G
    have hnorm : ((puigCenter ↥(Sbar : Subgroup (G ⧸ D))).map
        (Sbar : Subgroup (G ⧸ D)).subtype).Normal :=
      normal_map_puigCenter_sylow hp hpodd hQodd hQ' Sbar
    rw [hSbarcoe, map_puigCenter_sylow_mk'_pComplCore hp S] at hnorm
    have hcomap := hnorm.comap (mk' D)
    rw [Subgroup.comap_map_eq, QuotientGroup.ker_mk'] at hcomap
    rw [sup_comm]
    exact hcomap
  ·
    rw [hD, pComplCore_eq_top_of_not_dvd hdvd, top_sup_eq]
    infer_instance

theorem coe_pComplCore_sup_map_puigCenter_sylow [Finite G] (S : Sylow p G) :
    ((pComplCore p G ⊔ (puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype :
        Subgroup G) : Set G)
      = (pComplCore p G : Set G) * ((puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype :
        Set G) :=
  Subgroup.normal_mul _ _

theorem conj_mem_pComplCore_sup_map_puigCenter_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) (S : Sylow p G) {x : G}
    (hx : x ∈ pComplCore p G ⊔ (puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype)
    (g : G) :
    g * x * g⁻¹ ∈ pComplCore p G ⊔ (puigCenter ↥(S : Subgroup G)).map (S : Subgroup G).subtype :=
  (normal_pComplCore_sup_map_puigCenter_sylow hp hGodd S).conj_mem x hx g

end CFSG.FeitThompson

end
