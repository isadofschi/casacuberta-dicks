/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/LocalAnalysis/AGLEmbedding/KFactProofs/ONanLieOutDiagBasic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.Tactic.Group

/-! VENDOR shim: `quotCenter_mulEquiv` from `CFSG.LocalAnalysis.AGLEmbedding.KFactProofs.ONanLieOutDiagBasic`
(AxiomMath/CFSG 965a077, Apache-2.0), copied verbatim. Upstream that module reaches about 1800 modules
(O'Nan/Lie outer-diagonal analysis); `EvenF4AutomorphismNormalForm` needs only this Mathlib-only lemma. -/

public section

namespace CFSG.AGLEmbedding.LieOut

open scoped commutatorElement

theorem quotCenter_mulEquiv {P S : Type*} [Group P] [Group S] (f : P →* S)
    (hf : Function.Surjective f) (hker : f.ker ≤ Subgroup.center P)
    (hperf : ⁅(⊤ : Subgroup P), (⊤ : Subgroup P)⁆ = ⊤) :
    Nonempty (P ⧸ Subgroup.center P ≃* S ⧸ Subgroup.center S) := by
  set q : P →* S ⧸ Subgroup.center S := (QuotientGroup.mk' (Subgroup.center S)).comp f with hq
  have hqs : Function.Surjective q := (QuotientGroup.mk'_surjective _).comp hf
  have hker_q : q.ker = Subgroup.center P := by
    refine le_antisymm (fun n hn => ?_) (fun z hz => ?_)
    · have hn1 : f n ∈ Subgroup.center S := by
        have := MonoidHom.mem_ker.1 hn
        simpa [hq] using this
      have hcomm : ∀ v : P, ⁅n, v⁆ ∈ Subgroup.center P := fun v => hker (by
        rw [MonoidHom.mem_ker, map_commutatorElement, commutatorElement_eq_one_iff_mul_comm]
        exact (Subgroup.mem_center_iff.1 hn1 (f v)).symm)
      let h : P →* Subgroup.center P :=
        { toFun := fun v => ⟨⁅n, v⁆, hcomm v⟩
          map_one' := by apply Subtype.ext; simp
          map_mul' := fun v v' => by
            apply Subtype.ext
            have hc : v * ⁅n, v'⁆ * v⁻¹ = ⁅n, v'⁆ := by
              rw [Subgroup.mem_center_iff.1 (hcomm v') v, mul_inv_cancel_right]
            change ⁅n, v * v'⁆ = ⁅n, v⁆ * ⁅n, v'⁆
            calc ⁅n, v * v'⁆ = ⁅n, v⁆ * (v * ⁅n, v'⁆ * v⁻¹) := by
                  simp only [commutatorElement_def]; group
              _ = ⁅n, v⁆ * ⁅n, v'⁆ := by rw [hc] }
      have hle : ⁅(⊤ : Subgroup P), (⊤ : Subgroup P)⁆ ≤ h.ker := by
        rw [Subgroup.commutator_le]
        intro a _ b _
        rw [MonoidHom.mem_ker, map_commutatorElement, commutatorElement_eq_one_iff_mul_comm]
        exact Subtype.ext (Subgroup.mem_center_iff.1 (h b).2 (h a))
      rw [hperf] at hle
      rw [Subgroup.mem_center_iff]
      intro g
      have := congrArg Subtype.val (MonoidHom.mem_ker.1 (hle (Subgroup.mem_top g)))
      change ⁅n, g⁆ = 1 at this
      exact ((commutatorElement_eq_one_iff_mul_comm).1 this).symm
    · have : f z ∈ Subgroup.center S := Subgroup.map_center_le_center hf ⟨z, hz, rfl⟩
      exact (QuotientGroup.eq_one_iff _).2 this
  exact ⟨(QuotientGroup.quotientMulEquivOfEq hker_q.symm).trans
    (QuotientGroup.quotientKerEquivOfSurjective q hqs)⟩

end CFSG.AGLEmbedding.LieOut
