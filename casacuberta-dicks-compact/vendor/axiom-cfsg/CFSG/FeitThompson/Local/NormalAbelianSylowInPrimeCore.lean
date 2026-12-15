/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NormalAbelianSylowInPrimeCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Foundations.QuotientOrderByNormal
import CFSG.FeitThompson.Local.AbelianGeneratedPrimeCoreConstraint
import CFSG.FeitThompson.Local.FittingOfComplementaryPrimeCore
public import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PiCoreQuotientPiCore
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {p : ℕ}

theorem map_mk'_pComplCore_le_pCore_quotient_of_normal_abelian_sylow [Finite G]
    [Group.IsSolvable G] (hp : p.Prime) (hGodd : Odd (Nat.card G)) (S : Sylow p G)
    {A : Subgroup G} (hAS : A ≤ (S : Subgroup G))
    (hAnormal : (A.subgroupOf (S : Subgroup G)).Normal) (hAcomm : IsMulCommutative A) :
    A.map (QuotientGroup.mk' (pComplCore p G)) ≤ pCore p (G ⧸ pComplCore p G) := by
  have := Fact.mk hp
  have hDnormal : (pComplCore p G).Normal := pComplCore_normal p G
  set f := QuotientGroup.mk' (pComplCore p G) with hf
  have hfsurj : Function.Surjective f := QuotientGroup.mk'_surjective _
  have hA'p : IsPGroup p (A.map f) := (S.isPGroup.to_le hAS).map f
  have hA'comm : IsMulCommutative (A.map f) := Subgroup.map_isMulCommutative A f
  have hQnormal : (pCore p (G ⧸ pComplCore p G)).Normal := pCore_normal p _
  have hQp : IsPGroup p (pCore p (G ⧸ pComplCore p G)) := isPGroup_pCore hp _
  have hQS : pCore p (G ⧸ pComplCore p G) ≤ (S : Subgroup G).map f := by
    have := hQp.le_sylow_of_normal (S.mapSurjective hfsurj)
    rwa [S.coe_mapSurjective hfsurj] at this
  have hnorm : pCore p (G ⧸ pComplCore p G) ≤ normalizer ((A.map f : Subgroup (G ⧸ _)) : Set _) :=
    hQS.trans ((Subgroup.map_mono
      (Subgroup.le_normalizer_of_normal_subgroupOf (hK := hAnormal) hAS)).trans
        (Subgroup.le_normalizer_map f))
  exact le_pCore_of_le_sSup_of_inf_pCore_le hp (odd_natCard_quotient _ hGodd)
    (pComplCore_quotient_pComplCore p G) hQp inf_le_left (𝒜 := {A.map f})
    (fun B hB => hB ▸ hA'comm) (fun B hB => hB ▸ hA'p) (fun B hB => hB ▸ hnorm)
    (le_of_eq sSup_singleton.symm)

theorem le_tCore_of_normal_abelian_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) (S : Sylow p G) {A : Subgroup G} (hAS : A ≤ (S : Subgroup G))
    (hAnormal : (A.subgroupOf (S : Subgroup G)).Normal) (hAcomm : IsMulCommutative A) :
    A ≤ tCore p G :=
  le_tCore_iff.2 (map_mk'_pComplCore_le_pCore_quotient_of_normal_abelian_sylow hp hGodd S hAS
    hAnormal hAcomm)

theorem le_tCore_of_normal_abelian_of_natCard_eq [Finite G] [Group.IsSolvable G]
    (hp : p.Prime) (hGodd : Odd (Nat.card G)) {S : Subgroup G}
    (hS : Nat.card S = p ^ (Nat.card G).factorization p) {A : Subgroup G} (hAS : A ≤ S)
    (hAnormal : (A.subgroupOf S).Normal) (hAcomm : IsMulCommutative A) :
    A ≤ tCore p G := by
  have := Fact.mk hp
  have hSyl : ((Sylow.ofCard S hS : Sylow p G) : Subgroup G) = S := Sylow.coe_ofCard S hS
  exact le_tCore_of_normal_abelian_sylow hp hGodd (Sylow.ofCard S hS)
    (by rw [hSyl]; exact hAS) (by rw [hSyl]; exact hAnormal) hAcomm

theorem le_of_normal_abelian_sylow_of_eq_comap [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) {S : Subgroup G}
    (hS : Nat.card S = p ^ (Nat.card G).factorization p) {A : Subgroup G} (hAS : A ≤ S)
    (hAnormal : (A.subgroupOf S).Normal) (hAcomm : IsMulCommutative A)
    {D : Subgroup G} [D.Normal] (hD : D = pComplCore p G)
    {T : Subgroup G} (hT : T = (pCore p (G ⧸ D)).comap (QuotientGroup.mk' D)) :
    A ≤ T := by
  subst hD
  rw [hT, ← tCore_eq_comap]
  exact le_tCore_of_normal_abelian_of_natCard_eq hp hGodd hS hAS hAnormal hAcomm

theorem map_subtype_le_tCore_of_normal_abelian_sylow [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) (S : Sylow p G) (A : Subgroup (S : Subgroup G)) [A.Normal]
    [IsMulCommutative A] :
    A.map (S : Subgroup G).subtype ≤ tCore p G := by
  refine le_tCore_of_normal_abelian_sylow hp hGodd S (Subgroup.map_subtype_le A) ?_
    (Subgroup.map_isMulCommutative A _)
  change (Subgroup.comap (S : Subgroup G).subtype (A.map (S : Subgroup G).subtype)).Normal
  rw [Subgroup.comap_map_eq_self_of_injective (S : Subgroup G).subtype_injective]
  infer_instance

theorem sylow_le_tCore_of_isMulCommutative [Finite G] [Group.IsSolvable G] (hp : p.Prime)
    (hGodd : Odd (Nat.card G)) (S : Sylow p G) (hS : IsMulCommutative (S : Subgroup G)) :
    (S : Subgroup G) ≤ tCore p G :=
  le_tCore_of_normal_abelian_sylow hp hGodd S le_rfl
    (by rw [Subgroup.subgroupOf_self]; infer_instance) hS

end

end CFSG.FeitThompson
