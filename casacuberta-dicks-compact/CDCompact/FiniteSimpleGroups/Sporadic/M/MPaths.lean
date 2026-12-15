/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.CoxeterFamily
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

/-!
# The Monster: symmetric groups on induced paths of the `Y₄₄₃` diagram

`G = SporadicName.M.Group` is TauCeti's group presented by the `Y₄₄₃` presentation
(`TauCeti.Sporadic.Monster.presentation`, Ivanov–Bray): twelve involutions `t₀, …, t₁₁`
(`Fin 12`; `a = 0`, arms `1-2-3-4`, `5-6-7-8`, `9-10-11`) with the Coxeter relations of

```text
4 - 3 - 2 - 1 - 0 - 5 - 6 - 7 - 8
                |
                9 - 10 - 11
```

and two further relators. Through TauCeti's `mulEquivPresentedGroupCoxeterAppend` the generators
`t i` satisfy the Coxeter relations (`t_cox`) and Ivanov's central relator
`(t₀ t₉ t₁₀ t₁₁ t₁ t₂ t₅)⁹ = 1` (`t_central`), and they generate `G` (`closure_t`). No model of
`M` and no property of `G` beyond its presentation is used.

Induced paths give homomorphisms from symmetric groups (`CoxeterFamily.pathHom`):

| j | path components of `Γ_j` (factor order) | `P j` |
|---|---|---|
| 1 | `1-2-3`, `5-6-7`, `9-10-11` | `S4 × S4 × S4` |
| 2 | `2-3-4`, `7-8`, `5-0-9-10-11` | `S4 × S3 × S6` |
| 3 | `3-4`, `6-7-8`, `1-0-9-10-11` | `S3 × S4 × S6` |
| 4 | `4`, `8`, `10-11`, `2-1-0-5-6` | `S2 × S2 × S3 × S6` |

and `phi : S7 →* G` on the path `4-3-2-1-0-5`.

## References

* A. A. Ivanov, *Y-groups via transitive extension*, J. Algebra 218 (1999), 412–435.
-/

namespace CDCompact.MonsterM

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup CoxeterFamily

/-- The carrier of the Monster. -/
abbrev G : Type := SporadicName.M.Group

/-- The Coxeter matrix of the `Y₄₄₃` diagram. -/
abbrev cox : CoxeterMatrix (Fin 12) := Monster.coxeterMatrix

/-- The Coxeter-append form of the presentation. -/
abbrev Q : Type :=
  PresentedGroup (cox.relationsSet ∪ Relator.relatorSet Monster.adjoinedRelators)

/-- TauCeti's identification of the carrier with the Coxeter-append form. -/
noncomputable def eQ : G ≃* Q := TauCeti.Sporadic.Monster.mulEquivPresentedGroupCoxeterAppend

/-- The generator `tᵢ` (0-based). -/
noncomputable def t (i : Fin 12) : G := eQ.symm (PresentedGroup.of i)

/-- The Coxeter relations. -/
theorem t_cox : IsCoxeterFamily cox t := fun i j => by
  have h : PresentedGroup.mk (cox.relationsSet ∪ Relator.relatorSet Monster.adjoinedRelators)
      (cox.relation i j) = 1 := PresentedGroup.one_of_mem (Or.inl ⟨(i, j), rfl⟩)
  rw [CoxeterMatrix.relation, map_pow, map_mul] at h
  rw [t, t, ← map_mul, ← map_pow]
  exact (congrArg eQ.symm h).trans (map_one _)

/-- Ivanov's central relator `(t₀ t₉ t₁₀ t₁₁ t₁ t₂ t₅)⁹ = 1` (`a b₃ c₃ d₃ b₁ c₁ b₂`). -/
theorem t_central : (t 0 * t 9 * t 10 * t 11 * t 1 * t 2 * t 5) ^ 9 = 1 := by
  have h : PresentedGroup.mk (cox.relationsSet ∪ Relator.relatorSet Monster.adjoinedRelators)
      Monster.centralInvolutionRelator.toFreeGroup = 1 :=
    PresentedGroup.one_of_mem (Or.inr (Relator.mem_relatorSet.2 ⟨_, by simp, rfl⟩))
  rw [Monster.centralInvolutionRelator_def] at h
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
macro "m_decide" : tactic =>
  `(tactic| (simp only [IsPath, cox, Monster.coxeterMatrix_apply, Monster.edges_def,
    CoxeterMatrix.A, Matrix.of_apply]; decide))

/-! ### The paths -/

/-- `1-2-3` -/
def p123 : Fin (4 - 1) → Fin 12 := ![1, 2, 3]
/-- `5-6-7` -/
def p567 : Fin (4 - 1) → Fin 12 := ![5, 6, 7]
/-- `9-10-11` -/
def p91011 : Fin (4 - 1) → Fin 12 := ![9, 10, 11]
/-- `2-3-4` -/
def p234 : Fin (4 - 1) → Fin 12 := ![2, 3, 4]
/-- `7-8` -/
def p78 : Fin (3 - 1) → Fin 12 := ![7, 8]
/-- `5-0-9-10-11` -/
def p50911 : Fin (6 - 1) → Fin 12 := ![5, 0, 9, 10, 11]
/-- `3-4` -/
def p34 : Fin (3 - 1) → Fin 12 := ![3, 4]
/-- `6-7-8` -/
def p678 : Fin (4 - 1) → Fin 12 := ![6, 7, 8]
/-- `1-0-9-10-11` -/
def p10911 : Fin (6 - 1) → Fin 12 := ![1, 0, 9, 10, 11]
/-- `4` -/
def p4 : Fin (2 - 1) → Fin 12 := ![4]
/-- `8` -/
def p8 : Fin (2 - 1) → Fin 12 := ![8]
/-- `10-11` -/
def p1011 : Fin (3 - 1) → Fin 12 := ![10, 11]
/-- `2-1-0-5-6` -/
def p21056 : Fin (6 - 1) → Fin 12 := ![2, 1, 0, 5, 6]
/-- `4-3-2-1-0-5` -/
def pLong : Fin (7 - 1) → Fin 12 := ![4, 3, 2, 1, 0, 5]

theorem isPath_p123 : IsPath cox p123 := by unfold p123; m_decide
theorem isPath_p567 : IsPath cox p567 := by unfold p567; m_decide
theorem isPath_p91011 : IsPath cox p91011 := by unfold p91011; m_decide
theorem isPath_p234 : IsPath cox p234 := by unfold p234; m_decide
theorem isPath_p78 : IsPath cox p78 := by unfold p78; m_decide
theorem isPath_p50911 : IsPath cox p50911 := by unfold p50911; m_decide
theorem isPath_p34 : IsPath cox p34 := by unfold p34; m_decide
theorem isPath_p678 : IsPath cox p678 := by unfold p678; m_decide
theorem isPath_p10911 : IsPath cox p10911 := by unfold p10911; m_decide
theorem isPath_p4 : IsPath cox p4 := by unfold p4; m_decide
theorem isPath_p8 : IsPath cox p8 := by unfold p8; m_decide
theorem isPath_p1011 : IsPath cox p1011 := by unfold p1011; m_decide
theorem isPath_p21056 : IsPath cox p21056 := by unfold p21056; m_decide
theorem isPath_pLong : IsPath cox pLong := by unfold pLong; m_decide

/-! ### The block groups and their homomorphisms -/

/-- `S4 × S4 × S4`. -/
abbrev P1 : Type := Perm (Fin 4) × Perm (Fin 4) × Perm (Fin 4)
/-- `S4 × S3 × S6`. -/
abbrev P2 : Type := Perm (Fin 4) × Perm (Fin 3) × Perm (Fin 6)
/-- `S3 × S4 × S6`. -/
abbrev P3 : Type := Perm (Fin 3) × Perm (Fin 4) × Perm (Fin 6)
/-- `S2 × S2 × S3 × S6`. -/
abbrev P4 : Type := Perm (Fin 2) × Perm (Fin 2) × Perm (Fin 3) × Perm (Fin 6)

/-- `ψ₁ : S4 × S4 × S4 → G` on `1-2-3`, `5-6-7`, `9-10-11`. -/
noncomputable def psi1 : P1 →* G :=
  (pathHom t_cox p123 isPath_p123).noncommCoprod
    ((pathHom t_cox p567 isPath_p567).noncommCoprod (pathHom t_cox p91011 isPath_p91011)
      (commute_pathHom _ _ _ _ _ (by unfold p567 p91011; m_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p123 p567; m_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ _ (by unfold p123 p91011; m_decide) _ _))

/-- `ψ₂ : S4 × S3 × S6 → G` on `2-3-4`, `7-8`, `5-0-9-10-11`. -/
noncomputable def psi2 : P2 →* G :=
  (pathHom t_cox p234 isPath_p234).noncommCoprod
    ((pathHom t_cox p78 isPath_p78).noncommCoprod (pathHom t_cox p50911 isPath_p50911)
      (commute_pathHom _ _ _ _ _ (by unfold p78 p50911; m_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p234 p78; m_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ _ (by unfold p234 p50911; m_decide) _ _))

/-- `ψ₃ : S3 × S4 × S6 → G` on `3-4`, `6-7-8`, `1-0-9-10-11`. -/
noncomputable def psi3 : P3 →* G :=
  (pathHom t_cox p34 isPath_p34).noncommCoprod
    ((pathHom t_cox p678 isPath_p678).noncommCoprod (pathHom t_cox p10911 isPath_p10911)
      (commute_pathHom _ _ _ _ _ (by unfold p678 p10911; m_decide)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p34 p678; m_decide) _ _).mul_right
        (commute_pathHom _ _ _ _ _ (by unfold p34 p10911; m_decide) _ _))

/-- `ψ₄ : S2 × S2 × S3 × S6 → G` on `4`, `8`, `10-11`, `2-1-0-5-6`. -/
noncomputable def psi4 : P4 →* G :=
  (pathHom t_cox p4 isPath_p4).noncommCoprod
    ((pathHom t_cox p8 isPath_p8).noncommCoprod
      ((pathHom t_cox p1011 isPath_p1011).noncommCoprod (pathHom t_cox p21056 isPath_p21056)
        (commute_pathHom _ _ _ _ _ (by unfold p1011 p21056; m_decide)))
      (fun x y => by
        rw [MonoidHom.noncommCoprod_apply]
        exact (commute_pathHom _ _ _ _ _ (by unfold p8 p1011; m_decide) _ _).mul_right
          (commute_pathHom _ _ _ _ _ (by unfold p8 p21056; m_decide) _ _)))
    (fun x y => by
      rw [MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]
      exact (commute_pathHom _ _ _ _ _ (by unfold p4 p8; m_decide) _ _).mul_right
        ((commute_pathHom _ _ _ _ _ (by unfold p4 p1011; m_decide) _ _).mul_right
          (commute_pathHom _ _ _ _ _ (by unfold p4 p21056; m_decide) _ _)))

/-- The path `4-3-2-1-0-5`. -/
noncomputable def phi : Perm (Fin 7) →* G := pathHom t_cox pLong isPath_pLong

end CDCompact.MonsterM
