/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/GroupTheory/QuasiDihedralFusion/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import Mathlib.GroupTheory.Sylow

/-! VENDOR shim: `exists_conj_le_sylow`, copied from AxiomMath/CFSG 965a077
(`CFSG/GroupTheory/QuasiDihedralFusion/Basic.lean`, Apache-2.0). It is the only declaration that
`LieType.Chevalley.OrdinaryRootCentralizerGeneration` uses from that module, whose imports pull in
quasidihedral/wreathed fusion and character-theory pieces (about 230 modules). -/

public section

namespace CFSG.QuasiDihedralFusion

open scoped Pointwise

universe u

variable {H : Type u} [Group H] [Finite H]

theorem exists_conj_le_sylow {p : ℕ} [Fact p.Prime] (K : Subgroup H) (S : Sylow p H)
    (hSK : (S : Subgroup H) ≤ K) (W : Subgroup H) (hWK : W ≤ K) (hW : IsPGroup p W) :
    ∃ c ∈ K, W.map (MulAut.conj c).toMonoidHom ≤ S := by
  let S' : Sylow p K := S.subtype hSK
  have hW' : IsPGroup p (W.subgroupOf K) :=
    hW.of_equiv (Subgroup.subgroupOfEquivOfLe hWK).symm
  obtain ⟨P, hP⟩ := hW'.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq K P S'
  refine ⟨(g : H), g.property, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  have hwP : (⟨w, hWK hw⟩ : K) ∈ (P : Subgroup K) := hP hw
  have hmem : MulAut.conj g (⟨w, hWK hw⟩ : K) ∈ ((g • P : Sylow p K) : Subgroup K) := by
    rw [Sylow.coe_subgroup_smul]
    exact Subgroup.smul_mem_pointwise_smul _ _ _ hwP
  rw [hg] at hmem
  have hmem' : MulAut.conj g (⟨w, hWK hw⟩ : K) ∈ (S : Subgroup H).subgroupOf K := by
    rw [← Sylow.coe_subtype S hSK]
    exact hmem
  exact hmem'

end CFSG.QuasiDihedralFusion
