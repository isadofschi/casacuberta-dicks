/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Solvable
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.Solvable

/-!
# Maximal solvable subgroups

`Subgroup.IsMaxSolvable M`: `M` is solvable and no strictly larger subgroup is solvable.
Maximal solvability is invariant under conjugation (`isMaxSolvable_conjugateBy`). In a nonsolvable
group a maximal solvable subgroup is proper (`IsMaxSolvable.ne_top`), and it is a maximal subgroup
as soon as its nonsolvable overgroups are trivial (`IsMaxSolvable.isCoatom`). In a finite group
every solvable subgroup lies in a maximal solvable one (`exists_isMaxSolvable_ge`), and a property
of subgroups that holds for maximal solvable subgroups and is stable under intersecting with them
holds for every intersection of a nonempty family of maximal solvable subgroups
(`sInf_induction_of_isMaxSolvable`).
-/

open Subgroup

namespace Subgroup

variable {G : Type*} [Group G]

/-- `M` is a maximal solvable subgroup. -/
def IsMaxSolvable (M : Subgroup G) : Prop :=
  Group.IsSolvable M ∧ ∀ S : Subgroup G, M ≤ S → Group.IsSolvable S → S = M

theorem isMaxSolvable_conjugateBy {L : Subgroup G} (hL : IsMaxSolvable L) (g : G) :
    IsMaxSolvable (conjugateBy g L) := by
  refine ⟨isSolvable_conjugateBy g hL.1, fun S hS hSs => ?_⟩
  have h1 : L ≤ conjugateBy g⁻¹ S := by rw [le_conjugateBy_iff, inv_inv]; exact hS
  have h2 := hL.2 _ h1 (isSolvable_conjugateBy_iff.mpr hSs)
  rw [← h2, conjugateBy_conjugateBy_inv]

theorem isMaxSolvable_conjugateBy_iff {g : G} {L : Subgroup G} :
    IsMaxSolvable (conjugateBy g L) ↔ IsMaxSolvable L :=
  ⟨fun h => by have h' := isMaxSolvable_conjugateBy h g⁻¹; rwa [conjugateBy_inv_conjugateBy] at h',
    fun h => isMaxSolvable_conjugateBy h g⟩

theorem IsMaxSolvable.eq_of_le {L L' : Subgroup G} (hL : IsMaxSolvable L) (hL' : IsMaxSolvable L')
    (h : L ≤ L') : L' = L :=
  hL.2 _ h hL'.1

/-- A proper subgroup of a maximal solvable subgroup is not maximal solvable. -/
theorem IsMaxSolvable.not_isMaxSolvable_of_le_of_ne {H K : Subgroup G} (hK : IsMaxSolvable K)
    (hH : H ≤ K) (hne : H ≠ K) : ¬ IsMaxSolvable H :=
  fun h => hne (h.2 K hH hK.1).symm

/-- A maximal solvable subgroup of a nonsolvable group is proper. -/
theorem IsMaxSolvable.ne_top {L : Subgroup G} (hL : IsMaxSolvable L) (hG : ¬ Group.IsSolvable G) :
    L ≠ ⊤ := by
  rintro rfl
  have := hL.1
  exact hG (Group.isSolvable_of_surjective (f := (⊤ : Subgroup G).subtype)
    (fun x => ⟨⟨x, Subgroup.mem_top x⟩, rfl⟩))

/-- If `B` is maximal solvable in a nonsolvable group and every nonsolvable overgroup of `B` is
`⊤`, then `B` is a maximal subgroup. -/
theorem IsMaxSolvable.isCoatom {B : Subgroup G} (hB : IsMaxSolvable B)
    (hG : ¬ Group.IsSolvable G) (hover : ∀ H : Subgroup G, B ≤ H → ¬ Group.IsSolvable H → H = ⊤) :
    IsCoatom B := by
  refine ⟨hB.ne_top hG, fun H hBH => ?_⟩
  by_cases hH : Group.IsSolvable H
  · exact absurd (hB.2 H hBH.le hH) hBH.ne'
  · exact hover H hBH.le hH

section Finite

variable [Finite G]

/-- In a finite group, every solvable subgroup lies in a maximal solvable subgroup. -/
theorem exists_isMaxSolvable_ge {S : Subgroup G} (hS : Group.IsSolvable S) :
    ∃ L : Subgroup G, S ≤ L ∧ IsMaxSolvable L := by
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  obtain ⟨L, hSL, hmax⟩ := Finite.exists_le_maximal (p := fun T : Subgroup G => Group.IsSolvable T)
    hS
  exact ⟨L, hSL, hmax.1, fun T hLT hT => (hmax.eq_of_le hT hLT).symm⟩

/-- If a predicate `P` holds for all maximal solvable subgroups and is preserved by `X ↦ X ⊓ L` for
`L` maximal solvable, then it holds for the intersection of any nonempty family of maximal
solvable subgroups. -/
theorem sInf_induction_of_isMaxSolvable (P : Subgroup G → Prop)
    (hL : ∀ L, IsMaxSolvable L → P L) (hstep : ∀ X L, P X → IsMaxSolvable L → P (X ⊓ L))
    (𝓜 : Set (Subgroup G)) (hne : 𝓜.Nonempty) (hmax : ∀ L ∈ 𝓜, IsMaxSolvable L) :
    P (sInf 𝓜) := by
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  have hfin : 𝓜.Finite := Set.toFinite 𝓜
  have key : ∀ (s : Finset (Subgroup G)) (hs : s.Nonempty), (∀ L ∈ s, IsMaxSolvable L) →
      P (s.inf id) := by
    intro s hs
    refine Finset.Nonempty.cons_induction
      (motive := fun s _ => (∀ L ∈ s, IsMaxSolvable L) → P (s.inf id)) ?_ ?_ hs
    · intro a h
      simpa using hL a (h a (Finset.mem_singleton_self a))
    · intro a s ha _ ih h
      rw [Finset.inf_cons, id, inf_comm]
      exact hstep _ _ (ih fun L hL' => h L (Finset.mem_cons_of_mem hL'))
        (h a (Finset.mem_cons_self a s))
  have h := key hfin.toFinset (by simpa using hne) (fun L hL' => hmax L (by simpa using hL'))
  rwa [Finset.inf_id_eq_sInf, Set.Finite.coe_toFinset] at h

end Finite

end Subgroup
