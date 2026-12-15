/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Inv
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Wit1
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Wit2
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Wit3
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Wit4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for the Fischer group `Fi₂₃`

`Fi23M = ⟨Ca, …, Cj⟩ ≤ (LaneMatrix 3 253)ˣ`: the `253`-dimensional `𝔽₃`-model of the Fischer group
`Fi₂₃` (`Fi23Model`, ATLAS `F23G1-f3r253B0`), onto which TauCeti's presented `Fi₂₃` (Praeger–Soicher,
`fi23Presentation`) maps (`exists_surjective_Fi23M`).

The generators `a, …, j` of the presentation (Coxeter graph `a-b-c-d-e-f-g-j`, `d-h-i`) are split
into four groups by the labels `1 1 1 1 | 2 2 | 3 3 | 4 4`: `X = (a, b, c, d | e, f | g, i | h, j)`,
and each member is *defined* as `K j = ⟨X_k : lab k ≠ j⟩` (found and checked in GAP):
* `K1 = ⟨e, f, g, h, i, j⟩ = S₅ × S₃` (order `720`);
* `K2 = ⟨a, b, c, d, g, h, i, j⟩ = S₇ × S₃` (order `30240`);
* `K3 = ⟨a, b, c, d, e, f, h, j⟩ = W(E₇) = 2 × Sp₆(2)` (order `2903040`);
* `K4 = ⟨a, b, c, d, e, f, g, i⟩ = 2 × S₈` (order `80640`).
No order or structure of the members is used in Lean. The four conditions:
* `generate`: every generator of `Fi23M` is some `X_k`, and `X_k ∈ K j` for `j ≠ lab k`;
* `ne_top`: each `K j` has an invariant violated by a generator of `Fi23M` (`Fi23Inv`): `K1`
  normalizes `⟨h i⟩ = O₃(K1)` (`d` does not); `K2` normalizes `⟨g j⟩ = O₃(K2)` (`f` does not); `K3`
  centralizes `j` (`g` does not); `K4` centralizes `i` (`h` does not);
* `noWitnessFreeQuotient` (`Fi23Wit1`–`Fi23Wit4`): an absolute witness kills `H0 = ⟨⟨c0²⟩⟩`
  (`killsWitnessFree_of_witness`; `A₅`, `A₇`, `Sp₆(2)`, `A₈`); the tops are `D₁₂`, `D₁₂`, `C₂`, `C₂ × C₂`
  (`noWitnessFreeQuotient_of_killsWitnessFree₂`).

All computations run in `U = (LaneMatrix 3 253)ˣ` by `decide +kernel` (about `1125` packed products
in the literal modules `Fi23Lit*`, and the `57` relators in `Fi23Rel*`); the members are transported
from `KU j ≤ U` into `↥Fi23M` by `Subgroup.subgroupOf`. The other modules are generated data.

## References

* C. E. Praeger, L. H. Soicher, *Low Rank Representations and Graphs for Sporadic Groups*,
  Cambridge University Press, 1997, Chapter 4.
* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.Fi23253

open TauCeti TauCeti.Sporadic

/-- The member `K j`, as a subgroup of the model `Fi23M`. -/
def K (j : Fin 4) : Subgroup ↥Fi23M := (KU j).subgroupOf Fi23M

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KU_le j)).symm

theorem wit (j : Fin 4) : KillTop ↥(KU j) := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_killTop (equivK j) (wit j)

/-- A generator of `Fi23M` outside `KU j`. -/
theorem exists_notMem (j : Fin 4) : ∃ g ∈ Fi23M, g ∉ KU j := by
  fin_cases j
  exacts [⟨Cd, Cd_mem, KU1_ne⟩, ⟨Cf, Cf_mem, KU2_ne⟩, ⟨Cg, Cg_mem, KU3_ne⟩, ⟨Ch, Ch_mem, KU4_ne⟩]

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  obtain ⟨g, hg, hgK⟩ := exists_notMem j
  have hA : (⟨g, hg⟩ : ↥Fi23M) ∈ K j := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at hA
  exact hgK hA

/-- The join of the triple intersections, as a subgroup of `U`. -/
abbrev SU : Subgroup U := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map Fi23M.subtype

/-- `SpU` maps into the join of the triple intersections. -/
theorem SpU_le : SpU ≤ SU := by
  refine iSup_le fun i x hx ↦ ?_
  have hx' : ∀ j, j ≠ i → x ∈ KU j := fun j hj ↦ Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hx j) hj
  have hxM : x ∈ Fi23M := by
    refine KU_le (i + 1) (hx' _ ?_)
    fin_cases i <;> decide
  refine ⟨⟨x, hxM⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hj ↦ ?_), rfl⟩
  rw [K, Subgroup.mem_subgroupOf]
  exact hx' j hj

/-- **The triple intersections generate `Fi23M`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : Fi23M ≤ SU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [SpU_le X1_Sp, SpU_le X2_Sp, SpU_le X3_Sp, SpU_le X4_Sp, SpU_le X5_Sp, SpU_le X6_Sp,
      SpU_le X7_Sp, SpU_le X9_Sp, SpU_le X8_Sp, SpU_le X10_Sp])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`Fi₂₃` carries a four-subgroup family**: `S₅ × S₃`, `S₇ × S₃`, `W(E₇)` and `2 × S₈` in the
`253`-dimensional `𝔽₃`-model `Fi23M`. -/
noncomputable def fourSubgroupData : FourSubgroupData ↥Fi23M where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.Fi23253
