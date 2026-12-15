/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.QuotientGroup.Defs
import CDCompact.Shared.GroupTheory.Solvable

/-!
# Separating families of subgroups: [OS02, §1, Lemma 1.1]

The definitions `IsSeparatingFamily` ([OS02, §1]) and `SLV G` (the
family of solvable subgroups), and [OS02, Lemma 1.1].

These are [OS02] notions: every proof step that mentions them lives in `OS/` (the facts about the
finite simple groups that the [OS02, §6] arguments consume, with no reference to families, are in
`FiniteSimpleGroups/`).
-/

open scoped Pointwise

namespace CDCompact

variable {G : Type*} [Group G]

/-- A *separating family* of subgroups ([OS02, §1]): a nonempty family,
closed under conjugation, not containing `G`, closed under subgroups, and closed under solvable
extensions. -/
structure IsSeparatingFamily (F : Set (Subgroup G)) : Prop where
  nonempty : F.Nonempty
  conj_mem : ∀ H ∈ F, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F
  top_notMem : (⊤ : Subgroup G) ∉ F
  le_mem : ∀ H ∈ F, ∀ K : Subgroup G, K ≤ H → K ∈ F
  ext_mem : ∀ H ∈ F, ∀ K : Subgroup G, H ≤ K → ∀ (_ : (H.subgroupOf K).Normal),
    Group.IsSolvable (K ⧸ H.subgroupOf K) → K ∈ F

/-- `SLV`: the family of solvable subgroups. -/
def SLV (G : Type) [Group G] : Set (Subgroup G) :=
  {H | Group.IsSolvable H}

/-- **[OS02, Lemma 1.1]** Each maximal member of a separating family is self-normalizing. -/
theorem normalizer_eq_of_maximal {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {M : Subgroup G} (hM : M ∈ F) (hmax : ∀ K ∈ F, M ≤ K → K = M) : Subgroup.normalizer (M : Set G) = M := by
  refine le_antisymm (fun g hg => ?_) Subgroup.le_normalizer
  set K := Subgroup.zpowers g ⊔ M
  have hMK : M ≤ K := le_sup_right
  have hKN : K ≤ Subgroup.normalizer (M : Set G) := sup_le ((Subgroup.zpowers_le).mpr hg) Subgroup.le_normalizer
  have hnorm : (M.subgroupOf K).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hMK).mpr hKN
  have hK : K ∈ F :=
    hF.ext_mem M hM K hMK hnorm (Subgroup.isSolvable_quotient_zpowers_sup M hg hnorm)
  have : K = M := hmax K hK hMK
  rw [← this]
  exact Subgroup.mem_sup_left (Subgroup.mem_zpowers g)

end CDCompact
