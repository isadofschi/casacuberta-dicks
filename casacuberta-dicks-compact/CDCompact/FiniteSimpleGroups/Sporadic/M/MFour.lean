/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.M.MCollapse
import CDCompact.FiniteSimpleGroups.Sporadic.M.MKill
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for the Monster, with no model of `M`

`G = SporadicName.M.Group`, TauCeti's `Y₄₄₃` presentation on the involutions `t₀, …, t₁₁`.
Split the generators: `C₁ = {0, 4, 8}`, `C₂ = {1, 6}`, `C₃ = {2, 5}`, `C₄ = {3, 7, 9}`; the nodes
`10, 11` lie in every member (labelled `C₁`). The member `K j` is the image of `ψ j : P j →* G`
(`MPaths`), whose domain is the product of the symmetric groups of the path components of
`Γ_j = {nodes ∉ C_j}`. Then:
* `generate`: for `i ∉ C_j`, `t i = ψ_j (transposition) ∈ K j`, so `t i` lies in the triple
  intersection of its own label, and the `t i` generate `G` (`closure_t`);
* `noWitnessFreeQuotient`: `K j` is a surjective image of `P j` (`noWitnessFreeQuotient_P1` … in `MKill`);
* `ne_top` (by Lagrange, no model): `G` contains `g7` of order `7` (`orderOf_g7`, needs
  `Nontrivial G`), but `7 ∤ |P j|` (all blocks have at most 6 points).
This is a Coxeter-parabolic family on the `Y₄₄₃` presentation, not the `2`-local family of
[AS, (6.4)].
-/

namespace CDCompact.MonsterM

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup CoxeterFamily

/-! ### The four members -/

/-- The members `K j = ψ j (P j)`, indexed `0, …, 3`. -/
noncomputable def K : Fin 4 → Subgroup G := ![psi1.range, psi2.range, psi3.range, psi4.range]

/-- Evaluates the order of a block group. -/
macro "m_card_decide" : tactic =>
  `(tactic| (simp only [Fintype.card_prod, Fintype.card_perm, Fintype.card_fin, Nat.factorial] <;>
    decide))

/-! ### Generators of the members

`gen j x ∈ P j` is the adjacent transposition of the node `x` in its path component (`1` for
`x ∉ Γ_j`). -/

/-- On `1-2-3`, `5-6-7`, `9-10-11`. -/
def gen1 : Fin 12 → P1 :=
  ![1, (transposition 0, 1, 1), (transposition 1, 1, 1), (transposition 2, 1, 1), 1,
    (1, transposition 0, 1), (1, transposition 1, 1), (1, transposition 2, 1), 1,
    (1, 1, transposition 0), (1, 1, transposition 1), (1, 1, transposition 2)]

/-- On `2-3-4`, `7-8`, `5-0-9-10-11`. -/
def gen2 : Fin 12 → P2 :=
  ![(1, 1, transposition 1), 1, (transposition 0, 1, 1), (transposition 1, 1, 1),
    (transposition 2, 1, 1), (1, 1, transposition 0), 1, (1, transposition 0, 1),
    (1, transposition 1, 1), (1, 1, transposition 2), (1, 1, transposition 3),
    (1, 1, transposition 4)]

/-- On `3-4`, `6-7-8`, `1-0-9-10-11`. -/
def gen3 : Fin 12 → P3 :=
  ![(1, 1, transposition 1), (1, 1, transposition 0), 1, (transposition 0, 1, 1),
    (transposition 1, 1, 1), 1, (1, transposition 0, 1), (1, transposition 1, 1),
    (1, transposition 2, 1), (1, 1, transposition 2), (1, 1, transposition 3),
    (1, 1, transposition 4)]

/-- On `4`, `8`, `10-11`, `2-1-0-5-6`. -/
def gen4 : Fin 12 → P4 :=
  ![(1, 1, 1, transposition 2), (1, 1, 1, transposition 1), (1, 1, 1, transposition 0), 1,
    (transposition 0, 1, 1, 1), (1, 1, 1, transposition 3), (1, 1, 1, transposition 4), 1,
    (1, transposition 0, 1, 1), 1, (1, 1, transposition 0, 1), (1, 1, transposition 1, 1)]

theorem psi1_apply (a b c : Perm (Fin 4)) : psi1 (a, b, c) =
    pathHom t_cox p123 isPath_p123 a *
      (pathHom t_cox p567 isPath_p567 b * pathHom t_cox p91011 isPath_p91011 c) := by
  rw [psi1, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]

theorem psi2_apply (a : Perm (Fin 4)) (b : Perm (Fin 3)) (c : Perm (Fin 6)) : psi2 (a, b, c) =
    pathHom t_cox p234 isPath_p234 a *
      (pathHom t_cox p78 isPath_p78 b * pathHom t_cox p50911 isPath_p50911 c) := by
  rw [psi2, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]

theorem psi3_apply (a : Perm (Fin 3)) (b : Perm (Fin 4)) (c : Perm (Fin 6)) : psi3 (a, b, c) =
    pathHom t_cox p34 isPath_p34 a *
      (pathHom t_cox p678 isPath_p678 b * pathHom t_cox p10911 isPath_p10911 c) := by
  rw [psi3, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]

theorem psi4_apply (a b : Perm (Fin 2)) (c : Perm (Fin 3)) (d : Perm (Fin 6)) :
    psi4 (a, b, c, d) =
      pathHom t_cox p4 isPath_p4 a * (pathHom t_cox p8 isPath_p8 b *
        (pathHom t_cox p1011 isPath_p1011 c * pathHom t_cox p21056 isPath_p21056 d)) := by
  rw [psi4, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply,
    MonoidHom.noncommCoprod_apply]

theorem gen1_spec (x : Fin 12) (hx : x ∈ [1, 2, 3, 5, 6, 7, 9, 10, 11]) :
    psi1 (gen1 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen1, Matrix.cons_val, psi1_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

theorem gen2_spec (x : Fin 12) (hx : x ∈ [0, 2, 3, 4, 5, 7, 8, 9, 10, 11]) :
    psi2 (gen2 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen2, Matrix.cons_val, psi2_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

theorem gen3_spec (x : Fin 12) (hx : x ∈ [0, 1, 3, 4, 6, 7, 8, 9, 10, 11]) :
    psi3 (gen3 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen3, Matrix.cons_val, psi3_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

theorem gen4_spec (x : Fin 12) (hx : x ∈ [0, 1, 2, 4, 5, 6, 8, 10, 11]) :
    psi4 (gen4 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen4, Matrix.cons_val, psi4_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

/-! ### The family -/

/-- The label of `t i`: `0, 4, 8, 10, 11 ↦ C₁`, `1, 6 ↦ C₂`, `2, 5 ↦ C₃`, `3, 7, 9 ↦ C₄`
(`t₁₀, t₁₁` lie in every member). -/
def label : Fin 12 → Fin 4 := ![0, 1, 2, 3, 0, 2, 1, 3, 0, 3, 0, 0]

theorem t_mem_K (i : Fin 12) (j : Fin 4) (hj : j ≠ label i) : t i ∈ K j := by
  fin_cases i <;> fin_cases j <;>
    first
    | exact (hj (by decide)).elim
    | exact ⟨gen1 _, gen1_spec _ (by decide)⟩
    | exact ⟨gen2 _, gen2_spec _ (by decide)⟩
    | exact ⟨gen3 _, gen3_spec _ (by decide)⟩
    | exact ⟨gen4 _, gen4_spec _ (by decide)⟩

/-- **A four-subgroup family for the Monster** ([AS, (6.1)] form; Coxeter-parabolic members on
TauCeti's `Y₄₄₃` presentation, no model of `M`). `hG : Nontrivial G` holds at the call site
because `G` is isomorphic to a simple group. -/
noncomputable def fourSubgroupData (hG : Nontrivial G) : FourSubgroupData G where
  K := K
  ne_top i := by
    fin_cases i
    · exact range_ne_top_of_orderOf psi1 (orderOf_g7 hG) (by m_card_decide)
    · exact range_ne_top_of_orderOf psi2 (orderOf_g7 hG) (by m_card_decide)
    · exact range_ne_top_of_orderOf psi3 (orderOf_g7 hG) (by m_card_decide)
    · exact range_ne_top_of_orderOf psi4 (orderOf_g7 hG) (by m_card_decide)
  noWitnessFreeQuotient i := by
    fin_cases i
    · exact noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective psi1) noWitnessFreeQuotient_P1
    · exact noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective psi2) noWitnessFreeQuotient_P2
    · exact noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective psi3) noWitnessFreeQuotient_P3
    · exact noWitnessFreeQuotient_of_surjective _ (MonoidHom.rangeRestrict_surjective psi4) noWitnessFreeQuotient_P4
  generate := by
    rw [eq_top_iff, ← closure_t, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    refine Subgroup.mem_iSup_of_mem (label i) ?_
    simp only [Subgroup.mem_iInf]
    exact fun j hj => t_mem_K i j hj

end CDCompact.MonsterM
