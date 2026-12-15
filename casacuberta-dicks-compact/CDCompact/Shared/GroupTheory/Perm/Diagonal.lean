/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Subgroup.Simple
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Isomorphisms from simple groups and diagonal subgroups

* `nonempty_mulEquiv_range_of_isSimpleGroup`: a simple group is isomorphic to any nontrivial
  homomorphic image.
* `nonempty_mulEquiv_of_diag`: if `D ≤ A × B` projects onto a simple `U ≤ A` with `|D| ≤ |U|` and
  onto a nontrivial `K ≤ B`, then `K ≅ U`. Used to identify a subgroup `K` of one permutation model
  with a known simple group `U` given on other points, from a sifting computation of `|D|`:
  `D = ⟨(u₁, k₁), (u₂, k₂)⟩`.
-/

namespace CDCompact.Perm

/-- **A simple group is isomorphic to each of its nontrivial homomorphic images.** -/
theorem nonempty_mulEquiv_range_of_isSimpleGroup {G H : Type*} [Group G] [Group H]
    [IsSimpleGroup G] (f : G →* H) (hf : f.range ≠ ⊥) : Nonempty (G ≃* f.range) := by
  have hker : f.ker = ⊥ := by
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal f.ker with h | h
    · exact h
    · exfalso
      apply hf
      rw [eq_bot_iff]
      rintro _ ⟨x, rfl⟩
      exact (MonoidHom.mem_ker).1 (h ▸ Subgroup.mem_top x)
  exact ⟨MonoidHom.ofInjective ((MonoidHom.ker_eq_bot_iff f).1 hker)⟩

/-- **A surjection from a simple group onto a nontrivial group is an isomorphism.** -/
theorem nonempty_mulEquiv_of_surjective {G H : Type*} [Group G] [Group H] [IsSimpleGroup G]
    [Nontrivial H] (f : G →* H) (hf : Function.Surjective f) : Nonempty (G ≃* H) := by
  have hr : f.range = ⊤ := MonoidHom.range_eq_top.2 hf
  obtain ⟨e⟩ := nonempty_mulEquiv_range_of_isSimpleGroup f (by rw [hr]; exact top_ne_bot)
  exact ⟨e.trans ((MulEquiv.subgroupCongr hr).trans Subgroup.topEquiv)⟩

/-- **Diagonal subgroups.** If `D ≤ A × B` maps onto a simple `U ≤ A` with `|D| ≤ |U|` and onto a
nontrivial `K ≤ B`, then `K ≅ U`. -/
theorem nonempty_mulEquiv_of_diag {A B : Type*} [Group A] [Group B] (D : Subgroup (A × B))
    [Finite D] (U : Subgroup A) (K : Subgroup B) [IsSimpleGroup U]
    (hU : D.map (MonoidHom.fst A B) = U) (hK : D.map (MonoidHom.snd A B) = K)
    (hcard : Nat.card D ≤ Nat.card U) (hKnt : K ≠ ⊥) : Nonempty (K ≃* U) := by
  set f := (MonoidHom.fst A B).comp D.subtype
  have hfr : f.range = U := by rw [MonoidHom.range_comp, Subgroup.range_subtype, hU]
  have hs : Function.Surjective f.rangeRestrict := f.rangeRestrict_surjective
  have hle : Nat.card f.range ≤ Nat.card D := Nat.card_le_card_of_surjective _ hs
  have hcardr : Nat.card D = Nat.card f.range := by
    have : Nat.card f.range = Nat.card U := by rw [hfr]
    omega
  have hinj : Function.Injective f :=
    MonoidHom.rangeRestrict_injective_iff.1
      ((Nat.bijective_iff_surjective_and_card _).2 ⟨hs, hcardr⟩).1
  let eD : D ≃* U := (MonoidHom.ofInjective hinj).trans (MulEquiv.subgroupCongr hfr)
  have : IsSimpleGroup D := eD.isSimpleGroup
  set g := (MonoidHom.snd A B).comp D.subtype
  have hgr : g.range = K := by rw [MonoidHom.range_comp, Subgroup.range_subtype, hK]
  obtain ⟨eK⟩ := nonempty_mulEquiv_range_of_isSimpleGroup g (hgr ▸ hKnt)
  exact ⟨((eK.trans (MulEquiv.subgroupCongr hgr)).symm).trans eD⟩

end CDCompact.Perm
