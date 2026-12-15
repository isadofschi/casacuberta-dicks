/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Sylow
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# Conjugate subgroups in the form `H.map (MulAut.conj g).toMonoidHom`

Rewriting lemmas for conjugate subgroups written as images under `MulAut.conj g` (the unfolded
form of `Subgroup.conjugateBy g H`; `rw` does not see through the abbreviation).

* `Subgroup.map_conj_inf`, `Subgroup.normalizer_map_conj`, `Subgroup.zpowers_map_conj`:
  conjugation commutes with `⊓`, normalizers and cyclic subgroups.
* `Subgroup.map_conj_eq_of_mem_normalizer`, `Subgroup.mem_normalizer_of_map_conj_eq`: `n`
  normalizes `V` iff `n V n⁻¹ = V`.
* `Subgroup.map_map_conj_comm`: conjugation commutes with taking images.
* `Subgroup.Normal.map_conj_le`, `Subgroup.normal_of_forall_map_conj_le`: `M` is normal iff
  `g M g⁻¹ ≤ M` for all `g`.
* `Sylow.coe_smul_eq_map_conj`: the action of `G` on Sylow subgroups is conjugation.
-/

namespace Subgroup

variable {G : Type*} [Group G]

theorem map_conj_inf (H K : Subgroup G) (g : G) :
    (H ⊓ K).map (MulAut.conj g).toMonoidHom =
      H.map (MulAut.conj g).toMonoidHom ⊓ K.map (MulAut.conj g).toMonoidHom :=
  Subgroup.map_inf_eq _ _ _ (MulAut.conj g).injective

/-- `N(g R g⁻¹) = g N(R) g⁻¹`. -/
theorem normalizer_map_conj (R : Subgroup G) (g : G) :
    Subgroup.normalizer ((R.map (MulAut.conj g).toMonoidHom : Subgroup G) : Set G) =
      (Subgroup.normalizer (R : Set G)).map (MulAut.conj g).toMonoidHom :=
  (Subgroup.map_equiv_normalizer_eq R (MulAut.conj g)).symm

theorem zpowers_map_conj (c g : G) :
    (Subgroup.zpowers c).map (MulAut.conj g).toMonoidHom = Subgroup.zpowers (g * c * g⁻¹) := by
  rw [MonoidHom.map_zpowers]
  rfl

theorem mem_normalizer_of_map_conj_eq {V : Subgroup G} {n : G}
    (h : V.map (MulAut.conj n).toMonoidHom = V) : n ∈ Subgroup.normalizer (V : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro y
  conv_rhs => rw [← h, mem_conjugateBy]
  simp [mul_assoc]

theorem map_conj_eq_of_mem_normalizer {V : Subgroup G} {n : G}
    (h : n ∈ Subgroup.normalizer (V : Set G)) : V.map (MulAut.conj n).toMonoidHom = V := by
  ext y
  rw [mem_conjugateBy]
  have := (Subgroup.mem_normalizer_iff.mp h (n⁻¹ * y * n))
  rw [this]
  simp [mul_assoc]

theorem map_map_conj_comm {G' : Type*} [Group G'] (f : G →* G') (S : Subgroup G) (l : G) :
    (S.map (MulAut.conj l).toMonoidHom).map f = (S.map f).map (MulAut.conj (f l)).toMonoidHom := by
  rw [Subgroup.map_map, Subgroup.map_map]
  congr 1
  ext x
  simp [map_mul, map_inv]

theorem Normal.map_conj_le {L : Subgroup G} (hL : L.Normal) (g : G) :
    L.map (MulAut.conj g).toMonoidHom ≤ L := by
  rintro _ ⟨x, hx, rfl⟩
  exact hL.conj_mem x hx g

theorem normal_of_forall_map_conj_le {M : Subgroup G}
    (h : ∀ g : G, M.map (MulAut.conj g).toMonoidHom ≤ M) : M.Normal :=
  ⟨fun n hn g => h g ⟨n, hn, rfl⟩⟩

end Subgroup

namespace Sylow

variable {G : Type*} [Group G]

theorem coe_smul_eq_map_conj (g : G) {p : ℕ} (S : Sylow p G) :
    ((g • S : Sylow p G) : Subgroup G) = (S : Subgroup G).map (MulAut.conj g).toMonoidHom := by
  ext x
  rw [Sylow.smul_def, Sylow.pointwise_smul_def, Subgroup.mem_pointwise_smul_iff_inv_smul_mem,
    Subgroup.mem_conjugateBy]
  rfl

end Sylow
