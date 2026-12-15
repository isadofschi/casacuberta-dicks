/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.MaxSolvableList
import CDCompact.FiniteSimpleGroups.Data.OSListData

/-!
# Building `OSGroupCore` from a conjugacy-form list

`osGroupCore_of` assembles `CDCompact.OSExamples.OSGroupCore` from
* the group-specific fields (`simple`, `not_solv`, `inv_conj`, `B_coatom`, `Hc_comm`),
* a `SolvList M` (solvable reps, solvable subgroups covered, no cross-containment),
* an `InterList M Hc` (two-term intersections).

The fields `maxSolv`, `cover`, `nonconj`, `inter` are proved in
`CDCompact.Shared.GroupTheory.MaxSolvableList`. `B_coatom` can be obtained from
`Subgroup.IsMaxSolvable.isCoatom` when `B` is one of the `M i`.
-/

namespace CDCompact.MaxSolvable


variable {G : Type} [Group G] [Finite G]

/-- **`OSGroupCore` from a conjugacy-form list.** -/
theorem osGroupCore_of {B : Subgroup G} {n k : ℕ} {M : Fin n → Subgroup G}
    {Hc : Fin k → Subgroup G} (hsimple : IsSimpleGroup G) (hns : ¬ Group.IsSolvable G)
    (hinv : ∀ x y : G, orderOf x = 2 → orderOf y = 2 → ∃ g, g * x * g⁻¹ = y)
    (hB : IsCoatom B) (hM : SolvList M) (hI : InterList M Hc)
    (hcomm : ∀ (j : Fin k) (x y : G), x ∈ Hc j → y ∈ Hc j → x * y = y * x) :
    OSExamples.OSGroupCore G B M Hc where
  simple := hsimple
  not_solv := hns
  inv_conj := hinv
  B_coatom := hB
  maxSolv := hM.isMaxSolvable
  cover := hM.cover_maxSolv
  nonconj := hM.nonconj
  inter := hI.inter hM
  Hc_comm := hcomm

/-- Variant with `B = M i₀` and `B_coatom` from "every nonsolvable overgroup of `B` is `⊤`". -/
theorem osGroupCore_of' {n k : ℕ} {M : Fin n → Subgroup G} {Hc : Fin k → Subgroup G} (i₀ : Fin n)
    (hsimple : IsSimpleGroup G) (hns : ¬ Group.IsSolvable G)
    (hinv : ∀ x y : G, orderOf x = 2 → orderOf y = 2 → ∃ g, g * x * g⁻¹ = y)
    (hM : SolvList M) (hI : InterList M Hc)
    (hover : ∀ H : Subgroup G, M i₀ ≤ H → ¬ Group.IsSolvable H → H = ⊤)
    (hcomm : ∀ (j : Fin k) (x y : G), x ∈ Hc j → y ∈ Hc j → x * y = y * x) :
    OSExamples.OSGroupCore G (M i₀) M Hc :=
  osGroupCore_of hsimple hns hinv ((hM.isMaxSolvable i₀).isCoatom hns hover)
    hM hI hcomm

end CDCompact.MaxSolvable
