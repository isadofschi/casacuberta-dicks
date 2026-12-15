/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONInv
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONWit1
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONWit2
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONWit3
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONWit4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for the O'Nan group `O'N`

`ONM = ⟨Ca, …, Cg⟩ ≤ (LaneMatrix 3 154)ˣ`: the `154`-dimensional `𝔽₃`-model of the O'Nan group
(`ONModel`), onto which TauCeti's presented `O'N` (`GPLTable.ON.1`) maps (`exists_surjective_ONM`).

The generators `a, …, g` of the presentation are split into four groups by the labels
`1 1 1 1 | 2 | 3 | 4`: `X = (a, b, f, g | c | d | e)`, and each member is *defined* as
`K j = ⟨X_k : lab k ≠ j⟩` (found and checked in GAP):
* `K1 = ⟨c, d, e⟩ = 2 × L₃(2):2` (order `672`);
* `K2 = ⟨a, b, d, e, f, g⟩ = A₆:((3 × 3):4)` (order `12960`);
* `K3 = ⟨a, b, c, e, f, g⟩ = (3 × 3):(A₆:4)` (order `12960`);
* `K4 = ⟨a, b, c, d, f, g⟩ = 4.L₃(4).2 = C(2A)` (order `161280`).
No order or structure of the members is used in Lean. The four conditions:
* `generate`: every generator of `ONM` is some `X_k`, and `X_k ∈ K j` for `j ≠ lab k`;
* `ne_top`: each `K j` has an invariant violated by a generator of `ONM` (`ONInv`): `K1` and `K4`
  centralize involutions `Z1`, `Z4` (not centralized by `b`, resp. `e`); `K2` and `K3` normalize
  `O₃(K j) = 3²` (not normalized by `c`, resp. `d`);
* `noWitnessFreeQuotient` (`ONWit1`–`ONWit4`): an absolute witness kills `H0 = ⟨⟨c0²⟩⟩`
  (`killsWitnessFree_of_witness`; `L₃(2)`, `A₆`, `A₆`, `4.L₃(4)`); for `K2`, `K3` the abelian layer
  `H0 ⊔ O₃(K j)` is killed too (`killsWitnessFree_of_abelian_layer`); the tops are `2 × 2`, `C₄`, `C₄`, `C₂`
  (`noWitnessFreeQuotient_of_killsWitnessFree₂`).

All computations run in `U = (LaneMatrix 3 154)ˣ` by `decide +kernel` (about `840` packed products in
the literal modules `ONLit*`, and `29` relators in `ONRel1`, `ONRel2`); the members are transported
from `KU j ≤ U` into `↥ONM` by `Subgroup.subgroupOf`. The other modules are generated data.

## References

* R. Lindenbergh, *Group Presentations Library*, record `GPLTable.ON.1` (after C. E. Praeger and
  L. H. Soicher, *Low Rank Representations and Graphs for Sporadic Groups*, CUP 1997).
* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.ON154

open TauCeti TauCeti.Sporadic

/-- The member `K j`, as a subgroup of the model `ONM`. -/
def K (j : Fin 4) : Subgroup ↥ONM := (KU j).subgroupOf ONM

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KU_le j)).symm

theorem wit (j : Fin 4) : KillTop ↥(KU j) := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_killTop (equivK j) (wit j)

/-- A generator of `ONM` outside `KU j`. -/
theorem exists_notMem (j : Fin 4) : ∃ g ∈ ONM, g ∉ KU j := by
  fin_cases j
  exacts [⟨Cb, Cb_mem, KU1_ne⟩, ⟨Cc, Cc_mem, KU2_ne⟩, ⟨Cd, Cd_mem, KU3_ne⟩, ⟨Ce, Ce_mem, KU4_ne⟩]

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  obtain ⟨g, hg, hgK⟩ := exists_notMem j
  have hA : (⟨g, hg⟩ : ↥ONM) ∈ K j := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at hA
  exact hgK hA

/-- The join of the triple intersections, as a subgroup of `U`. -/
abbrev SU : Subgroup U := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map ONM.subtype

/-- `SpU` maps into the join of the triple intersections. -/
theorem SpU_le : SpU ≤ SU := by
  refine iSup_le fun i x hx ↦ ?_
  have hx' : ∀ j, j ≠ i → x ∈ KU j := fun j hj ↦ Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hx j) hj
  have hxM : x ∈ ONM := by
    refine KU_le (i + 1) (hx' _ ?_)
    fin_cases i <;> decide
  refine ⟨⟨x, hxM⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hj ↦ ?_), rfl⟩
  rw [K, Subgroup.mem_subgroupOf]
  exact hx' j hj

/-- **The triple intersections generate `ONM`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : ONM ≤ SU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [SpU_le X1_Sp, SpU_le X2_Sp, SpU_le X5_Sp, SpU_le X6_Sp, SpU_le X7_Sp, SpU_le X3_Sp,
      SpU_le X4_Sp])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`O'N` carries a four-subgroup family**: `2 × L₃(2):2`, `A₆:((3 × 3):4)`, `(3 × 3):(A₆:4)` and
`4.L₃(4).2` in the `154`-dimensional model `ONM`. -/
noncomputable def fourSubgroupData : FourSubgroupData ↥ONM where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.ON154
