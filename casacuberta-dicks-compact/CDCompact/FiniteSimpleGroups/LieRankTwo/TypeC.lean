/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.Symplectic
import TauCeti.GroupTheory.SpecificGroups.CFSG.BasicProperties.TypeC

/-!
# `lieRankTwoDataC`: parabolic data for `PSp_{2r}(q)`, `r ≥ 3`

TauCeti identifies the group of a valid type-`C` index with `PSp_{2r}(𝔽_q)`
(`TypeCLieIndex.projectiveSymplecticEquivGroup`, `r = carrierRank + 1 ≥ 3`) and proves it simple
(`TypeCLieIndex.isSimpleGroup_group`). We transport `LieRankTwo.symplecticPreData` along
`Sp_{2r}(𝔽_q) ↠ PSp_{2r}(𝔽_q) ≃ carrier` and conclude with `RankTwoPreData.toData`: each
`U_J` contains `x_{2e₀}(1)`, which is not central, so its image is nontrivial.
The valid-index carrier is reached as in TauCeti's `ValidLieTypeIndex.isSimpleGroup_C`
(rewriting the assembled Steinberg map to the type-`C` one).
-/

open TauCeti Matrix

namespace CDCompact

/-- The carrier of `C_r(q)` has `RankTwoParabolicData`. -/
theorem rankTwoParabolicData_C {r : ℕ} {q : PrimePower} (hv : (LieTypeIndex.C r q).Valid) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  unfold ValidLieTypeIndex.Group
  rw [ValidLieTypeIndex.steinberg_C, GraphTwistedIndex.steinberg_C]
  let d : TypeCLieIndex := ⟨⟨_, hv⟩, trivial⟩
  have := d.isSimpleGroup_group
  have hm : 2 ≤ d.carrierRank + 1 := by
    have := d.three_le_rank
    simp only [TypeCLieIndex.carrierRank]
    omega
  let K := GaloisField d.1.characteristic d.1.fieldExponent
  let D := LieRankTwo.symplecticPreData K hm
  let f := d.projectiveSymplecticEquivGroup.toMonoidHom.comp
    (QuotientGroup.mk' (Subgroup.center (GLSymplecticFin (d.carrierRank + 1) K)))
  have hf : Function.Surjective f :=
    d.projectiveSymplecticEquivGroup.surjective.comp (QuotientGroup.mk'_surjective _)
  refine ⟨(D.map f hf).toData fun i h => ?_⟩
  let x := GLSymplecticFin.positiveLongRootTransvectionUnit (LieRankTwo.i0 hm) (1 : K)
  have hmem : f x ∈ (D.map f hf).U i ⊔ (D.map f hf).V i :=
    Subgroup.mem_sup_left (Subgroup.mem_map_of_mem f
      (LieRankTwo.positiveLong_mem_symplecticPreData_U hm i))
  rw [h] at hmem
  have hx := Subgroup.mem_bot.mp hmem
  simp only [f, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom] at hx
  apply LieRankTwo.positiveLong_not_mem_center (K := K) hm
  exact (QuotientGroup.eq_one_iff _).mp ((MulEquiv.map_eq_one_iff _).mp hx)

/-- **`lieRankTwoDataC`**: every `C_r(q)` carries `RankTwoParabolicData`. -/
theorem lieRankTwoDataC :
    ∀ d : ValidLieTypeIndex, (match d.1 with | .C _ _ => True | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hC _
  cases i <;> first | exact hC.elim | exact rankTwoParabolicData_C hv

end CDCompact
