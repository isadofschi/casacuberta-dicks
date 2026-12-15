/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Collapse
import CDCompact.OS.S4.Thm41.CombSegev

/-!
# [OS02, Cor. 4.2] for combinatorial complexes

`cor42`: if `K` is acyclic and `A`, `B` are acyclic `G`-subcomplexes containing every `G`-fixed
edge, then `A` and `B` meet. Otherwise the collapse `K / A / B`
(`Shared/AlgebraicTopology/CombComplex/Collapse.lean`) is acyclic (`acyclic_collapse`) and its
fixed part has the two vertices `a`, `b` but no edge, which contradicts `combSegev`.
-/

open Finsupp Set

namespace CDCompact.Comb

open CombComplex in
/-- **[OS02, Cor. 4.2], combinatorial form.** If `K` is acyclic and `A`, `B` are acyclic
`G`-subcomplexes containing every `G`-fixed edge, then `A` and `B` share a vertex. -/
theorem cor42 {G : Type} [Group G] [Finite G] {K : CombComplex G} (hK : K.Acyclic)
    (A B : K.Sub) (hA : A.Acyclic) (hB : B.Acyclic)
    (hfix : ∀ e : K.E, (∀ g : G, g • e = e) → e ∈ A.E ∨ e ∈ B.E) : (A.V ∩ B.V).Nonempty := by
  by_contra h
  have hAB : Disjoint A.V B.V := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h)
  have hK' := acyclic_collapse A B hAB hK hA hB
  rcases (combSegev G (K.collapse A B hAB) hK').1 with hnf | hfe
  · exact hnf ⟨Sum.inr false, fun g => rfl⟩
  let z : (K.collapse A B hAB).V →₀ ℤ := single (Sum.inr false) 1 - single (Sum.inr true) 1
  obtain ⟨w, hw, hdw⟩ := hfe 1 z
    (sub_mem (single_mem_supported ℤ 1 (fun g _ => rfl))
      (single_mem_supported ℤ 1 (fun g _ => rfl)))
    (by
      change (K.collapse A B hAB).d 1 z = 0
      rw [d_one_apply, map_sub, CDCompact.Tree.aug_single, CDCompact.Tree.aug_single, sub_self,
        single_zero])
  have hempty : (K.collapse A B hAB).perm.FixOf ((⊤ : Subgroup G) : Set G) 3 = ∅ := by
    ext e
    simp only [Set.mem_empty_iff_false, iff_false]
    intro he
    have hfixe : ∀ g : G, g • e.1 = e.1 := fun g =>
      congrArg Subtype.val (he g (Set.mem_univ _) : g • e = e)
    rcases hfix e.1 hfixe with h' | h'
    · exact e.2.1 h'
    · exact e.2.2 h'
  have hw' : w ∈ supported ℤ ℤ ((K.collapse A B hAB).perm.FixOf ((⊤ : Subgroup G) : Set G) 3) :=
    hw
  rw [hempty, supported_empty, Submodule.mem_bot] at hw'
  rw [hw'] at hdw
  rw [map_zero] at hdw
  have := congrArg (fun f => f (Sum.inr false)) hdw
  simp only [z, Finsupp.sub_apply, single_eq_same] at this
  rw [Finsupp.single_eq_of_ne (show (Sum.inr false : CV A B) ≠ Sum.inr true by simp)] at this
  simp at this

end CDCompact.Comb
