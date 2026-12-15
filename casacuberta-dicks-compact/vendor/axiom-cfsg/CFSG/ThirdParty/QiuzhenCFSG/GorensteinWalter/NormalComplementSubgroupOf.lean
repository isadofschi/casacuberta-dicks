/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/NormalComplementSubgroupOf.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalizerSubgroupCyclic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.Complement
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Lifting a normal complement from a subgroup type
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- A normal complement to the internal normalizer of `X.subgroupOf D`
lifts to the ambient subgroup equality used in the Section 4 bad-fibre
contract. -/
public theorem ambient_normalComplement_of_subgroupOf
    {G : Type u} [Group G] [Finite G]
    (D X : Subgroup G) (hXleD : X ≤ D)
    (Q : Subgroup D) (hQnormal : Q.Normal)
    (hcomp : Q.IsComplement'
      (Subgroup.normalizer (X.subgroupOf D : Set D))) :
    let QA : Subgroup G := Q.map D.subtype
    IsNormalIn QA D ∧
      D = QA ⊔ (D ⊓ Subgroup.normalizer (X : Set G)) ∧
      QA ⊓ (D ⊓ Subgroup.normalizer (X : Set G)) = ⊥ ∧
      Nat.card QA = Nat.card Q := by
  let QA : Subgroup G := Q.map D.subtype
  let ND : Subgroup D :=
    Subgroup.normalizer (X.subgroupOf D : Set D)
  have hNDmap : ND.map D.subtype =
      D ⊓ Subgroup.normalizer (X : Set G) := by
    rw [show ND = (D ⊓ Subgroup.normalizer (X : Set G)).subgroupOf D by
      exact normalizer_subgroupOf_eq_subgroupOf_inf_normalizer D X hXleD]
    rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr inf_le_left]
  have hQnormalAmbient : IsNormalIn QA D := by
    refine ⟨Subgroup.map_subtype_le Q, ?_⟩
    intro d hd q hq
    rcases Subgroup.mem_map.mp hq with ⟨qD, hqD, rfl⟩
    let dD : D := ⟨d, hd⟩
    have hconj : dD * qD * dD⁻¹ ∈ Q :=
      hQnormal.conj_mem qD hqD dD
    exact Subgroup.mem_map.mpr ⟨dD * qD * dD⁻¹, hconj, rfl⟩
  have hsupmap := congrArg (fun H : Subgroup D => H.map D.subtype)
    hcomp.sup_eq_top
  have hsup : D = QA ⊔ (D ⊓ Subgroup.normalizer (X : Set G)) := by
    have hsup' : QA ⊔ (D ⊓ Subgroup.normalizer (X : Set G)) = D := by
      rw [Subgroup.map_sup, hNDmap,
        ← MonoidHom.range_eq_map D.subtype, Subgroup.range_subtype D] at hsupmap
      exact hsupmap
    exact hsup'.symm
  have hdisjMap : Disjoint QA
      (D ⊓ Subgroup.normalizer (X : Set G)) := by
    have h := Subgroup.disjoint_map D.subtype_injective hcomp.disjoint
    simpa [QA, ND, hNDmap] using h
  have hcard : Nat.card QA = Nat.card Q := by
    dsimp [QA]
    rw [Subgroup.card_map_of_injective D.subtype_injective]
  exact ⟨hQnormalAmbient, hsup, hdisjMap.eq_bot, hcard⟩

end CFSG.GorensteinWalter
