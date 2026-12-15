/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S3.Lemma32Counts
import CDCompact.OS.S2.Lemma26

/-!
# The family `SLV` of solvable subgroups ([OS02, Def. 1.0/2.1])

* `isSeparatingFamily_SLV`: for a finite nonsolvable group `G`, `SLV G` is a separating family
  (it is closed under conjugation and subgroups, does not contain `G`, and is closed under
  solvable extensions).
* `eulerIndex_of_isMaxIn`: `i_F(M) = 1` for `M` maximal in a separating family `F`
  (a restatement of `OSChain.eulerIndex_max`).
* `eulerIndex_eq_zero_of_not_chainCritical`: `i_F(H) = 0` when `Δ(F_{>H})` is acyclic, since then
  `χ(N(F_{>H})) = 1` (`posetEuler_set_eq_one`).
-/

open CDCompact.Nerve CDCompact.Smith Finsupp

namespace CDCompact

variable {G : Type} [Group G]

theorem isSeparatingFamily_SLV [Finite G] (h : ¬ Group.IsSolvable G) :
    IsSeparatingFamily (SLV G) where
  nonempty := ⟨⊥, by
    show Group.IsSolvable (⊥ : Subgroup G)
    infer_instance⟩
  conj_mem := by
    intro H hH g
    have hH' : Group.IsSolvable H := hH
    show Group.IsSolvable (H.map (MulAut.conj g).toMonoidHom)
    exact Group.isSolvable_of_isSolvable_injective
      (f := ((H.equivMapOfInjective (MulAut.conj g).toMonoidHom
        (MulAut.conj g).injective).symm : H.map (MulAut.conj g).toMonoidHom →* H))
      (H.equivMapOfInjective (MulAut.conj g).toMonoidHom (MulAut.conj g).injective).symm.injective
  top_notMem := by
    intro hT
    have hT' : Group.IsSolvable (⊤ : Subgroup G) := hT
    exact h (Group.isSolvable_of_isSolvable_injective
      (f := ((Subgroup.topEquiv (G := G)).symm : G →* (⊤ : Subgroup G)))
      (Subgroup.topEquiv (G := G)).symm.injective)
  le_mem := by
    intro H hH K hK
    have hH' : Group.IsSolvable H := hH
    show Group.IsSolvable K
    exact Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hK)
      (Subgroup.inclusion_injective hK)
  ext_mem := by
    intro H hH K hHK hn hq
    have hH' : Group.IsSolvable H := hH
    show Group.IsSolvable K
    have : Group.IsSolvable (H.subgroupOf K) :=
      Group.isSolvable_of_isSolvable_injective
        (f := ((Subgroup.subgroupOfEquivOfLe hHK : H.subgroupOf K ≃* H) : H.subgroupOf K →* H))
        (Subgroup.subgroupOfEquivOfLe hHK).injective
    exact Group.isSolvable_of_ker_le_range (H.subgroupOf K).subtype (QuotientGroup.mk' (H.subgroupOf K))
      (by simp [QuotientGroup.ker_mk'])

/-- `i_F(M) = 1` for `M` maximal in a separating family. -/
theorem eulerIndex_of_isMaxIn [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {M : Subgroup G} (hM : OSChain.IsMaxIn F M) : eulerIndex F M = 1 :=
  OSChain.eulerIndex_max hF hM

/-- `i_F(H) = 0` for non-critical `H` (`Δ(F_{>H})` acyclic). -/
theorem eulerIndex_eq_zero_of_not_chainCritical [Finite G] {F : Set (Subgroup G)}
    {H : Subgroup G} (h : ¬ ChainCritical F H) : eulerIndex F H = 0 := by
  have h' : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m := by
    unfold ChainCritical at h
    exact not_not.mp h
  rw [eulerIndex, posetEuler_set_eq_one _ h']
  simp

end CDCompact
