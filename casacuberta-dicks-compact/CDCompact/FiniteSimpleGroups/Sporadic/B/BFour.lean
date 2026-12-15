/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.B.BCollapse
import CDCompact.FiniteSimpleGroups.Sporadic.B.BKill
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for the Baby Monster, with no model of `B`

`G = SporadicName.B.Group`, TauCeti's `Y₄₃₃` presentation on the involutions `t₀, …, t₁₀`.
Split the generators: `C₁ = {0, 4}`, `C₂ = {3, 6}`, `C₃ = {2, 5}`, `C₄ = {1, 7, 8, 9, 10}`. The
member `K j` is the image of `ψ j : P j →* G` (`BPaths`), whose domain is the product of the
symmetric groups of the path components of `Γ_j = {nodes ∉ C_j}`. Then:
* `generate`: for `i ∉ C_j`, `t i = ψ_j (transposition) ∈ K j`, so `t i` lies in the triple
  intersection of its own label, and the `t i` generate `G` (`closure_t`);
* `noWitnessFreeQuotient`: `K j` is a surjective image of `P j` (`noWitnessFreeQuotient_P1` … in `BKill`);
* `ne_top` (by Lagrange, no model): `G` contains `g7` of order `7` (`orderOf_g7`, needs
  `Nontrivial G`), but `7 ∤ |P j|` (all blocks have at most 6 points).
This is a Coxeter-parabolic family on the `Y₄₃₃` presentation, not the `2`-local family of
[AS, (6.4)].
-/

namespace CDCompact.BabyM

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup CoxeterFamily

/-! ### The four members -/

/-- The members `K j = ψ j (P j)`, indexed `0, …, 3`. -/
noncomputable def K : Fin 4 → Subgroup G := ![psi1.range, psi2.range, psi3.range, psi4.range]

/-- Evaluates the order of a block group. -/
macro "b_card_decide" : tactic =>
  `(tactic| (simp only [Fintype.card_prod, Fintype.card_perm, Fintype.card_fin, Nat.factorial] <;>
    decide))

/-! ### Generators of the members

`gen j x ∈ P j` is the adjacent transposition of the node `x` in its path component (`1` for
`x ∉ Γ_j`). -/

/-- On `1-2-3`, `5-6-7`, `8-9-10`. -/
def gen1 : Fin 11 → P1 :=
  ![1, (transposition 0, 1, 1), (transposition 1, 1, 1), (transposition 2, 1, 1), 1,
    (1, transposition 0, 1), (1, transposition 1, 1), (1, transposition 2, 1),
    (1, 1, transposition 0), (1, 1, transposition 1), (1, 1, transposition 2)]

/-- On `0-1-2`, `5-4-8-9-10`, `7`. -/
def gen2 : Fin 11 → P2 :=
  ![(transposition 0, 1, 1), (transposition 1, 1, 1), (transposition 2, 1, 1), 1,
    (1, transposition 1, 1), (1, transposition 0, 1), 1, (1, 1, transposition 0),
    (1, transposition 2, 1), (1, transposition 3, 1), (1, transposition 4, 1)]

/-- On `0-1`, `3-4-8-9-10`, `6-7`. -/
def gen3 : Fin 11 → P3 :=
  ![(transposition 0, 1, 1), (transposition 1, 1, 1), 1, (1, transposition 0, 1),
    (1, transposition 1, 1), 1, (1, 1, transposition 0), (1, 1, transposition 1),
    (1, transposition 2, 1), (1, transposition 3, 1), (1, transposition 4, 1)]

/-- On `0`, `2-3-4-5-6`. -/
def gen4 : Fin 11 → P4 :=
  ![(transposition 0, 1), 1, (1, transposition 0), (1, transposition 1), (1, transposition 2),
    (1, transposition 3), (1, transposition 4), 1, 1, 1, 1]

theorem psi1_apply (a b c : Perm (Fin 4)) : psi1 (a, b, c) =
    pathHom t_cox p123 isPath_p123 a *
      (pathHom t_cox p567 isPath_p567 b * pathHom t_cox p8910 isPath_p8910 c) := by
  rw [psi1, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]

theorem psi2_apply (a : Perm (Fin 4)) (b : Perm (Fin 6)) (c : Perm (Fin 2)) : psi2 (a, b, c) =
    pathHom t_cox p012 isPath_p012 a *
      (pathHom t_cox p54810 isPath_p54810 b * pathHom t_cox p7 isPath_p7 c) := by
  rw [psi2, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]

theorem psi3_apply (a : Perm (Fin 3)) (b : Perm (Fin 6)) (c : Perm (Fin 3)) : psi3 (a, b, c) =
    pathHom t_cox p01 isPath_p01 a *
      (pathHom t_cox p34810 isPath_p34810 b * pathHom t_cox p67 isPath_p67 c) := by
  rw [psi3, MonoidHom.noncommCoprod_apply, MonoidHom.noncommCoprod_apply]

theorem psi4_apply (a : Perm (Fin 2)) (b : Perm (Fin 6)) : psi4 (a, b) =
    pathHom t_cox p0 isPath_p0 a * pathHom t_cox p23456 isPath_p23456 b := by
  rw [psi4, MonoidHom.noncommCoprod_apply]

theorem gen1_spec (x : Fin 11) (hx : x ∈ [1, 2, 3, 5, 6, 7, 8, 9, 10]) :
    psi1 (gen1 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen1, Matrix.cons_val, psi1_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

theorem gen2_spec (x : Fin 11) (hx : x ∈ [0, 1, 2, 4, 5, 7, 8, 9, 10]) :
    psi2 (gen2 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen2, Matrix.cons_val, psi2_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

theorem gen3_spec (x : Fin 11) (hx : x ∈ [0, 1, 3, 4, 6, 7, 8, 9, 10]) :
    psi3 (gen3 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen3, Matrix.cons_val, psi3_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

theorem gen4_spec (x : Fin 11) (hx : x ∈ [0, 2, 3, 4, 5, 6]) :
    psi4 (gen4 x) = t x := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [gen4, Matrix.cons_val, psi4_apply, map_one, mul_one, one_mul,
      pathHom_transposition] <;> rfl

/-! ### The family -/

/-- The label of `t i`: `0, 4 ↦ C₁`, `3, 6 ↦ C₂`, `2, 5 ↦ C₃`, `1, 7, 8, 9, 10 ↦ C₄`. -/
def label : Fin 11 → Fin 4 := ![0, 3, 2, 1, 0, 2, 1, 3, 3, 3, 3]

theorem t_mem_K (i : Fin 11) (j : Fin 4) (hj : j ≠ label i) : t i ∈ K j := by
  fin_cases i <;> fin_cases j <;>
    first
    | exact (hj (by decide)).elim
    | exact ⟨gen1 _, gen1_spec _ (by decide)⟩
    | exact ⟨gen2 _, gen2_spec _ (by decide)⟩
    | exact ⟨gen3 _, gen3_spec _ (by decide)⟩
    | exact ⟨gen4 _, gen4_spec _ (by decide)⟩

/-- **A four-subgroup family for the Baby Monster** ([AS, (6.1)] form; Coxeter-parabolic members
on TauCeti's `Y₄₃₃` presentation, no model of `B`). `hG : Nontrivial G` holds at the call site
because `G` is isomorphic to a simple group. -/
noncomputable def fourSubgroupData (hG : Nontrivial G) : FourSubgroupData G where
  K := K
  ne_top i := by
    fin_cases i
    · exact range_ne_top_of_orderOf psi1 (orderOf_g7 hG) (by b_card_decide)
    · exact range_ne_top_of_orderOf psi2 (orderOf_g7 hG) (by b_card_decide)
    · exact range_ne_top_of_orderOf psi3 (orderOf_g7 hG) (by b_card_decide)
    · exact range_ne_top_of_orderOf psi4 (orderOf_g7 hG) (by b_card_decide)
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

end CDCompact.BabyM
