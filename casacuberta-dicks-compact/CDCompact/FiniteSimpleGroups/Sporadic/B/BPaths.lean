/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.CoxeterFamily
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

/-!
# The Baby Monster: symmetric groups on induced paths of the `Y₄₃₃` diagram

`G = SporadicName.B.Group` is TauCeti's group presented by the `Y₄₃₃` presentation
(`TauCeti.Sporadic.BabyMonster.presentation`): eleven involutions `t₀, …, t₁₀` (`Fin 11`, the
source's `t₁, …, t₁₁`) with the Coxeter relations of

```text
t0 - t1 - t2 - t3 - t4 - t5 - t6 - t7
                    |
                    t8 - t9 - t10
```

and three further relators. Through TauCeti's `mulEquivPresentedGroupCoxeterAppend` the generators
`t i` satisfy the Coxeter relations (`t_cox`) and the first adjoined relator
`(t₄ t₃ t₂ t₅ t₆ t₇ t₈)⁹ = 1` (`t_extraOne`), and they generate `G` (`closure_t`). No model of `B`
and no property of `G` beyond its presentation is used.

Induced paths give homomorphisms from symmetric groups (`CoxeterFamily.pathHom`):

| j | path components of `Γ_j` (factor order) | `P j` |
|---|---|---|
| 1 | `1-2-3`, `5-6-7`, `8-9-10` | `S4 × S4 × S4` |
| 2 | `0-1-2`, `5-4-8-9-10`, `7` | `S4 × S6 × S2` |
| 3 | `0-1`, `3-4-8-9-10`, `6-7` | `S3 × S6 × S3` |
| 4 | `0`, `2-3-4-5-6` | `S2 × S6` |

and `phi : S7 →* G` on the path `0-1-2-3-4-5`.
-/

namespace CDCompact.BabyM

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup CoxeterFamily

/-- The carrier of the Baby Monster. -/
abbrev G : Type := SporadicName.B.Group

/-- The Coxeter matrix of the `Y₄₃₃` diagram. -/
abbrev cox : CoxeterMatrix (Fin 11) := BabyMonster.coxeterMatrix

/-- The Coxeter-append form of the presentation. -/
abbrev Q : Type :=
  PresentedGroup (cox.relationsSet ∪ Relator.relatorSet BabyMonster.adjoinedRelators)

/-- TauCeti's identification of the carrier with the Coxeter-append form. -/
noncomputable def eQ : G ≃* Q := TauCeti.Sporadic.BabyMonster.mulEquivPresentedGroupCoxeterAppend

/-- The generator `tᵢ` (0-based). -/
noncomputable def t (i : Fin 11) : G := eQ.symm (PresentedGroup.of i)

/-- The Coxeter relations. -/
theorem t_cox : IsCoxeterFamily cox t := fun i j => by
  have h : PresentedGroup.mk (cox.relationsSet ∪ Relator.relatorSet BabyMonster.adjoinedRelators)
      (cox.relation i j) = 1 := PresentedGroup.one_of_mem (Or.inl ⟨(i, j), rfl⟩)
  rw [CoxeterMatrix.relation, map_pow, map_mul] at h
  rw [t, t, ← map_mul, ← map_pow]
  exact (congrArg eQ.symm h).trans (map_one _)

/-- The first adjoined relator `(t₄ t₃ t₂ t₅ t₆ t₇ t₈)⁹ = 1` (source: `(t₅ t₄ t₃ t₆ t₇ t₈ t₉)⁹`). -/
theorem t_extraOne : (t 4 * t 3 * t 2 * t 5 * t 6 * t 7 * t 8) ^ 9 = 1 := by
  have h : PresentedGroup.mk (cox.relationsSet ∪ Relator.relatorSet BabyMonster.adjoinedRelators)
      BabyMonster.extraRelatorOne.toFreeGroup = 1 :=
    PresentedGroup.one_of_mem (Or.inr (Relator.mem_relatorSet.2 ⟨_, by simp, rfl⟩))
  rw [BabyMonster.extraRelatorOne_def] at h
  simp only [Relator.toFreeGroup_pow, Relator.toFreeGroup_mul, Relator.toFreeGroup_gen, map_pow,
    map_mul] at h
  simp only [t, ← map_mul, ← map_pow]
  exact (congrArg eQ.symm h).trans (map_one _)

/-- The generators generate `G`. -/
theorem closure_t : Subgroup.closure (Set.range t) = ⊤ := by
  rw [eq_top_iff]
  rintro z -
  obtain ⟨w, rfl⟩ := eQ.symm.surjective z
  have hw : w ∈ Subgroup.closure (Set.range PresentedGroup.of) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hw using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨k, rfl⟩ := hx
    exact Subgroup.subset_closure ⟨k, rfl⟩
  | one => rw [map_one]; exact one_mem _
  | mul a b _ _ ha hb => rw [map_mul]; exact mul_mem ha hb
  | inv a _ ha => rw [map_inv]; exact inv_mem ha

/-- Decides `IsPath` and the no-edge conditions from TauCeti's edge list. -/
macro "b_decide" : tactic =>
  `(tactic| (simp only [IsPath, cox, BabyMonster.coxeterMatrix_apply, BabyMonster.edges_eq,
    CoxeterMatrix.A, Matrix.of_apply]; decide))

/-! ### The paths -/

/-- `1-2-3` -/
def p123 : Fin (4 - 1) → Fin 11 := ![1, 2, 3]
/-- `5-6-7` -/
def p567 : Fin (4 - 1) → Fin 11 := ![5, 6, 7]
/-- `8-9-10` -/
def p8910 : Fin (4 - 1) → Fin 11 := ![8, 9, 10]
/-- `0-1-2` -/
def p012 : Fin (4 - 1) → Fin 11 := ![0, 1, 2]
/-- `5-4-8-9-10` -/
def p54810 : Fin (6 - 1) → Fin 11 := ![5, 4, 8, 9, 10]
/-- `7` -/
def p7 : Fin (2 - 1) → Fin 11 := ![7]
/-- `0-1` -/
def p01 : Fin (3 - 1) → Fin 11 := ![0, 1]
/-- `3-4-8-9-10` -/
def p34810 : Fin (6 - 1) → Fin 11 := ![3, 4, 8, 9, 10]
/-- `6-7` -/
def p67 : Fin (3 - 1) → Fin 11 := ![6, 7]
/-- `0` -/
def p0 : Fin (2 - 1) → Fin 11 := ![0]
/-- `2-3-4-5-6` -/
def p23456 : Fin (6 - 1) → Fin 11 := ![2, 3, 4, 5, 6]
/-- `0-1-2-3-4-5` -/
def pLong : Fin (7 - 1) → Fin 11 := ![0, 1, 2, 3, 4, 5]

theorem isPath_p123 : IsPath cox p123 := by unfold p123; b_decide
theorem isPath_p567 : IsPath cox p567 := by unfold p567; b_decide
theorem isPath_p8910 : IsPath cox p8910 := by unfold p8910; b_decide
theorem isPath_p012 : IsPath cox p012 := by unfold p012; b_decide
theorem isPath_p54810 : IsPath cox p54810 := by unfold p54810; b_decide
theorem isPath_p7 : IsPath cox p7 := by unfold p7; b_decide
theorem isPath_p01 : IsPath cox p01 := by unfold p01; b_decide
theorem isPath_p34810 : IsPath cox p34810 := by unfold p34810; b_decide
theorem isPath_p67 : IsPath cox p67 := by unfold p67; b_decide
theorem isPath_p0 : IsPath cox p0 := by unfold p0; b_decide
theorem isPath_p23456 : IsPath cox p23456 := by unfold p23456; b_decide
theorem isPath_pLong : IsPath cox pLong := by unfold pLong; b_decide

/-! ### The block groups and their homomorphisms -/

/-- `S4 × S4 × S4`. -/
abbrev P1 : Type := Perm (Fin 4) × Perm (Fin 4) × Perm (Fin 4)
/-- `S4 × S6 × S2`. -/
abbrev P2 : Type := Perm (Fin 4) × Perm (Fin 6) × Perm (Fin 2)
/-- `S3 × S6 × S3`. -/
abbrev P3 : Type := Perm (Fin 3) × Perm (Fin 6) × Perm (Fin 3)
/-- `S2 × S6`. -/
abbrev P4 : Type := Perm (Fin 2) × Perm (Fin 6)

/-- `ψ₁ : S4 × S4 × S4 → G` on `1-2-3`, `5-6-7`, `8-9-10`. -/
noncomputable def psi1 : P1 →* G :=
  (pathHom t_cox p123 isPath_p123).noncommCoprod
    ((pathHom t_cox p567 isPath_p567).noncommCoprod (pathHom t_cox p8910 isPath_p8910)
      (commute_pathHom _ _ _ _ _ (by unfold p567 p8910; b_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p123 p567; b_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ _ (by unfold p123 p8910; b_decide) _ _))

/-- `ψ₂ : S4 × S6 × S2 → G` on `0-1-2`, `5-4-8-9-10`, `7`. -/
noncomputable def psi2 : P2 →* G :=
  (pathHom t_cox p012 isPath_p012).noncommCoprod
    ((pathHom t_cox p54810 isPath_p54810).noncommCoprod (pathHom t_cox p7 isPath_p7)
      (commute_pathHom _ _ _ _ _ (by unfold p54810 p7; b_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p012 p54810; b_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ _ (by unfold p012 p7; b_decide) _ _))

/-- `ψ₃ : S3 × S6 × S3 → G` on `0-1`, `3-4-8-9-10`, `6-7`. -/
noncomputable def psi3 : P3 →* G :=
  (pathHom t_cox p01 isPath_p01).noncommCoprod
    ((pathHom t_cox p34810 isPath_p34810).noncommCoprod (pathHom t_cox p67 isPath_p67)
      (commute_pathHom _ _ _ _ _ (by unfold p34810 p67; b_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p01 p34810; b_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ _ (by unfold p01 p67; b_decide) _ _))

/-- `ψ₄ : S2 × S6 → G` on `0`, `2-3-4-5-6`. -/
noncomputable def psi4 : P4 →* G :=
  (pathHom t_cox p0 isPath_p0).noncommCoprod (pathHom t_cox p23456 isPath_p23456)
    (commute_pathHom _ _ _ _ _ (by unfold p0 p23456; b_decide))

/-- The path `0-1-2-3-4-5`. -/
noncomputable def phi : Perm (Fin 7) →* G := pathHom t_cox pLong isPath_pLong

end CDCompact.BabyM
