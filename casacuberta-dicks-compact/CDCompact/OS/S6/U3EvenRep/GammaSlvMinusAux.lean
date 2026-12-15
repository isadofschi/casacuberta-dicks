/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvMinusAux
import CDCompact.OS.S6.U3EvenRep.GammaSlvPlus

/-!
# `gamma_slv`, the case `r ∤ q + 1`: tools

* `gs_Ia`: an `M2'`-vertex is adjacent to an `M1`-vertex (via `y ∈ M2C^h` of prime order and the
  conjugate subgroups `M2C × ⟨t⟩ ≤ M1`-conjugate, `M2C × ⟨s⟩ ≤ M2'`, `t`, `s` involutions of
  `L₂(q)`);
* `k` even: `gs_M2'_not_le_M3` (`M2'` lies in no conjugate of `M3`: orders force `q = 4`, and
  then `M3^g = T₃^g ⊔ D` would centralize `M2C`), `gs_frattini` (an element of `M3` of order `3`
  is inverted by an element of even order of `M3`), `gs_three_in_M2'` (Sylow `3`),
  `gs_M2'_le_nrm` (`M2'^h ≤ N(⟨x⟩)` for `x ∈ M2'^h` of order `3`).

Split off `FiniteSimpleGroups/U3/EvenRep/GammaSlvMinusAux.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

section PSL

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

end PSL

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-! ### `M2'`-vertices meet `M1`-vertices (`gs_Ia`) -/

/-- **(3.8.2) `M2'` — `M1`**: an `M2'`-vertex containing `x` (odd order) is adjacent to an
`M1`-vertex containing `x`. -/
theorem gs_Ia {h x : G} (hB : gsV x (conjugateBy h (gsM2' S))) (hodd : Odd (orderOf x)) :
    ∃ g, x ∈ conjugateBy g S.M1 ∧ gsC x (conjugateBy h (gsM2' S)) (conjugateBy g S.M1) := by
  have := std_finite S
  obtain ⟨g₁, hg₁⟩ := gs_C1 S 1
  rw [conjugateBy_one] at hg₁
  have hxT := gs_mem_T_of_M2' S hB.2.2 hodd
  have hTB : gsK S (splitTorus (GaloisField 2 k)) ≤ gsK S (borel (GaloisField 2 k)) :=
    gsK_mono S splitTorus_le_borel
  have hxA : x ∈ conjugateBy (h * g₁) S.M1 := by
    rw [conjugateBy_mul]; exact conjugateBy_mono (hTB.trans hg₁) hxT
  have hA := gs_V_M1 S hxA
  refine ⟨h * g₁, hxA, gsC_of_R (gsR_symm hA ?_)⟩
  obtain ⟨y₀, hy₀, hyp, hyo⟩ := gs_C_prime S
  have hyo' : orderOf (h * y₀ * h⁻¹) = orderOf y₀ := orderOf_conj h y₀
  have h2 := PSL2Even.orderOf_evenC (gs_F_char S)
  have hw2 : orderOf (weyl (GaloisField 2 k)) = 2 := gs_orderOf_weyl
  obtain ⟨u, hu⟩ := involution_conj h2 hw2
  have hz : conjugateBy u (Subgroup.zpowers (PSL2Even.evenC (GaloisField 2 k))) =
      Subgroup.zpowers (weyl (GaloisField 2 k)) := by
    rw [conjugateBy, Subgroup.zpowers_map_conj, hu]
  obtain ⟨g₃, hg₃⟩ := gsK_conj S u (Subgroup.zpowers (PSL2Even.evenC (GaloisField 2 k)))
  rw [hz] at hg₃
  set H₁ := gsK S (Subgroup.zpowers (PSL2Even.evenC (GaloisField 2 k))) with hH₁
  have hH₁B : H₁ ≤ gsK S (borel (GaloisField 2 k)) :=
    gsK_mono S (Subgroup.zpowers_le.mpr (unipotent_le_borel PSL2Even.evenC_mem))
  have hcH : Nat.card (conjugateBy h H₁) = Nat.card S.M2C * 2 := by
    rw [card_conjugateBy, hH₁, card_gsK, Nat.card_zpowers, h2]
  refine gs_edge_conj (H := conjugateBy h H₁) (g := h * g₃ * h⁻¹) hA hB ?_ ?_
    (hyo' ▸ hyp) (hyo' ▸ hyo) ?_ ?_ ?_
  · rw [conjugateBy_mul]; exact gs_conj_mem_conjS.mpr (hg₁ (M2C_le_gsK S _ hy₀))
  · exact gs_conj_mem_conjS.mpr (M2C_le_gsK S _ hy₀)
  · rw [conjugateBy_mul]; exact conjugateBy_mono (hH₁B.trans hg₁)
  · rw [← conjugateBy_mul, inv_mul_cancel_right, conjugateBy_mul, ← hg₃]
    exact conjugateBy_mono (gsK_mono S (Subgroup.zpowers_le.mpr (weyl_mem_monomial (gs_F_four S))))
  · rw [hcH, hyo', mul_comm (Nat.card S.M2C)]
    exact mul_dvd_mul_left 2 (Subgroup.orderOf_dvd_natCard S.M2C hy₀)

end CDCompact.U3EvenRep
