/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/OrdinaryComponentJoins.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.Quasisimple
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

namespace CFSG.ComponentClassification.OrdinaryComponentJoins

theorem exists_le_of_le_sSup {G : Type*} [Group G] [Finite G]
    (component : Subgroup G) (hcomponent : IsComponentOf component ⊤)
    (subgroups : Set (Subgroup G)) (hsubnormal : ∀ subgroup ∈ subgroups, IsSubnormal subgroup ⊤)
    (hle : component ≤ sSup subgroups) : ∃ subgroup ∈ subgroups, component ≤ subgroup := by
  classical
  by_contra hnone
  have hcentralizes : sSup subgroups ≤ Subgroup.centralizer (component : Set G) := by
    apply sSup_le
    intro subgroup hmem
    have hnotLe : ¬ component ≤ subgroup := fun hcontained => hnone ⟨subgroup, hmem, hcontained⟩
    have hcommutes := (LocalComponents.subnormal_contains_or_commutes component subgroup
      hcomponent (hsubnormal subgroup hmem)).resolve_left hnotLe
    rw [Subgroup.commutator_comm] at hcommutes
    exact Subgroup.commutator_eq_bot_iff_le_centralizer.mp hcommutes
  have hcommutes : ⁅component, component⁆ = ⊥ :=
    Subgroup.commutator_eq_bot_iff_le_centralizer.mpr (hle.trans hcentralizes)
  let : Group.IsPerfect component := ⟨hcomponent.2.2.1⟩
  have hbot : component = ⊥ := by rwa [Subgroup.commutator_eq_self] at hcommutes
  exact (component.nontrivial_iff_ne_bot.mp (Quasisimple.nontrivial hcomponent.2.2)) hbot

theorem le_left_or_right {G : Type*} [Group G] [Finite G]
    (component left right : Subgroup G) (hcomponent : IsComponentOf component ⊤)
    (hleft : IsSubnormal left ⊤) (hright : IsSubnormal right ⊤) (hle : component ≤ left ⊔ right) :
    component ≤ left ∨ component ≤ right := by
  obtain ⟨containing, hmem, hcontained⟩ := exists_le_of_le_sSup component hcomponent {left, right}
    (by intro subgroup hsubgroup; rcases hsubgroup with rfl | rfl <;> assumption)
    (by simpa only [sSup_pair] using hle)
  rcases hmem with rfl | rfl
  · exact Or.inl hcontained
  · exact Or.inr hcontained

end CFSG.ComponentClassification.OrdinaryComponentJoins
