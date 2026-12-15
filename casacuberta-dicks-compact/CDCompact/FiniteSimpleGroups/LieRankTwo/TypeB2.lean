/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeC
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeBD
import TauCeti.GroupTheory.SpecificGroups.CFSG.BasicProperties.TypeB.Two

/-!
# `B₂(q)`: parabolic data, and `lieRankTwoDataBD` from `lieRankTwoDataBDHigh`

TauCeti identifies the group of `B₂(q)` (`q ≥ 4`) with `PSp₄(𝔽_q)`
(`TypeB2LieIndex.projectiveSymplecticEquivGroup`) and proves it simple. The symplectic pre-data of
`FiniteSimpleGroups/LieRankTwo/Symplectic.lean` works for `m = 2`, so the type-`C` argument applies verbatim.
-/

open TauCeti Matrix

namespace CDCompact

/-- The carrier of `B₂(q)` has `RankTwoParabolicData`. -/
theorem rankTwoParabolicData_B2 {q : PrimePower} (hv : (LieTypeIndex.B 2 q).Valid) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  unfold ValidLieTypeIndex.Group
  rw [ValidLieTypeIndex.steinberg_B, GraphTwistedIndex.steinberg_B]
  let d := TypeB2LieIndex.of q hv
  have := d.isSimpleGroup_group
  have hm : 2 ≤ 2 := le_rfl
  let K := GaloisField d.1.1.characteristic d.1.1.fieldExponent
  let D := LieRankTwo.symplecticPreData K hm
  let f := d.projectiveSymplecticEquivGroup.toMonoidHom.comp
    (QuotientGroup.mk' (Subgroup.center (GLSymplecticFin 2 K)))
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

/-- **`B_r(q)`, `D_r(q)`, `²D_r(q)`** carry `RankTwoParabolicData`: `B₂` here, the rest
`lieRankTwoDataBDHigh`. -/
theorem lieRankTwoDataBD :
    ∀ d : ValidLieTypeIndex,
      (match d.1 with | .B _ _ | .D _ _ | .twistedD _ _ => True | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hBD hd
  cases i with
  | B r q =>
    by_cases hr : r = 2
    · subst hr
      exact rankTwoParabolicData_B2 hv
    · exact lieRankTwoDataBDHigh ⟨_, hv⟩ hr hd
  | D r q => exact lieRankTwoDataBDHigh ⟨_, hv⟩ trivial hd
  | twistedD r q => exact lieRankTwoDataBDHigh ⟨_, hv⟩ trivial hd
  | _ => exact hBD.elim

end CDCompact
