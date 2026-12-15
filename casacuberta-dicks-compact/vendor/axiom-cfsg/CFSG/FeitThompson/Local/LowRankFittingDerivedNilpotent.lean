/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/LowRankFittingDerivedNilpotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
import CFSG.FeitThompson.Foundations.DerivedSubgroupCharacteristic
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorCentralizationFittingBound
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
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
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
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

variable {G : Type*} [Group G]

theorem map_subtype_fittingRaw_top (G : Type*) [Group G] [Finite G] :
    (fittingRaw ↥(⊤ : Subgroup G)).map (⊤ : Subgroup G).subtype = fittingRaw G := by
  have h : ((⊤ : Subgroup G).subtype)
      = ((Subgroup.topEquiv : (⊤ : Subgroup G) ≃* G) : (⊤ : Subgroup G) →* G) := rfl
  rw [h, map_fittingRaw_of_mulEquiv]

theorem exists_prime_relIndex_eq_pow_of_isChiefFactor [Finite G] [Group.IsSolvable G]
    {U V : Subgroup G} (h : IsChiefFactor U V) :
    ∃ p : ℕ, p.Prime ∧ ∃ k : ℕ, V.relIndex U = p ^ k := by
  have := h.normal_num
  have := h.normal_den
  obtain ⟨r, d, hr, -, e, -⟩ := exists_prime_mulEquiv_isIrreducible_of_isChiefFactor U V h
  refine ⟨r, hr, d, ?_⟩
  have h2 : V.relIndex U = Nat.card (↥U ⧸ V.subgroupOf U) := Subgroup.index_eq_card _
  rw [h2, Nat.card_congr (quotientFactorMulEquiv U V).toEquiv, Nat.card_congr e.toEquiv,
    Nat.card_congr Multiplicative.toAdd, Nat.card_fun, Nat.card_zmod, Nat.card_eq_fintype_card,
    Fintype.card_fin]

theorem commutator_le_fittingRaw [Finite G] [Group.IsSolvable G] (hodd : Odd (Nat.card G))
    (hrank : ∀ p : ℕ, p.Prime → elementaryAbelianPRank p ↥(fittingRaw G) ≤ 2) :
    _root_.commutator G ≤ fittingRaw G := by
  have key : _root_.commutator G ≤ (fittingRaw ↥(⊤ : Subgroup G)).map (⊤ : Subgroup G).subtype := by
    refine le_map_fittingRaw_subtype_of_forall_isChiefFactor le_top fun U V hUV hU => ?_
    rw [map_subtype_fittingRaw_top] at hU
    obtain ⟨p, hp, k, hk⟩ := exists_prime_relIndex_eq_pow_of_isChiefFactor hUV
    exact commutator_le_of_isChiefFactor_of_elementaryAbelianPRank_le_two hodd hp
      (N := fittingRaw G) (hrank p hp) hUV ⟨k, hk⟩ hU
  rwa [map_subtype_fittingRaw_top] at key

theorem closure_setOf_inv_mul_inv_mul_mul_le_fittingRaw [Finite G] [Group.IsSolvable G]
    (hodd : Odd (Nat.card G))
    (hrank : ∀ p : ℕ, p.Prime → elementaryAbelianPRank p ↥(fittingRaw G) ≤ 2) :
    Subgroup.closure {g : G | ∃ x y, x⁻¹ * y⁻¹ * x * y = g} ≤ fittingRaw G := by
  rw [closure_setOf_inv_mul_inv_mul_mul_eq_commutator]
  exact commutator_le_fittingRaw hodd hrank

theorem isNilpotent_commutator [Finite G] [Group.IsSolvable G] (hodd : Odd (Nat.card G))
    (hrank : ∀ p : ℕ, p.Prime → elementaryAbelianPRank p ↥(fittingRaw G) ≤ 2) :
    Group.IsNilpotent ↥(_root_.commutator G) :=
  Group.nilpotent_of_mulEquiv
    (Subgroup.subgroupOfEquivOfLe (commutator_le_fittingRaw hodd hrank))

end

end CFSG.FeitThompson
