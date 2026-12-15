/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThInv
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit1
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit2
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit3
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for the Thompson group `Th`

`ThM = ⟨Ca, …, Cu⟩ ≤ (BitMatrix 248)ˣ`: the `248`-dimensional `𝔽₂`-model of the Thompson group
(`ThModel`), onto which TauCeti's presented `Th` (Havas–Soicher–Wilson) maps
(`exists_surjective_ThM`).

The generators of the presentation are split into four groups by the labels `1 | 2 | 3 3 | 4 4 4 4`:
`X = (s | b | e, u | a, c, d, t)`, and each member is *defined* as `K j = ⟨X_k : lab k ≠ j⟩`
(found and checked in GAP):
* `K1 = ⟨a, b, c, d, e, t, u⟩ = N(3A) = (3 × G₂(3)):2`;
* `K2 = ⟨a, c, d, e, s, t, u⟩ = C(2A) = 2¹⁺⁸.A₉`;
* `K3 = ⟨a, b, c, d, s, t⟩`, of order `7056`;
* `K4 = ⟨b, e, s, u⟩ = 2⁹.L₃(2)`.
No order or structure of the members is used in Lean. The four conditions:
* `generate`: every generator of `ThM` is some `X_k`, and `X_k ∈ K j` for `j ≠ lab k`;
* `ne_top`: each `K j` has an invariant violated by a generator of `ThM` (`ThInv`): `K1` normalizes
  `⟨t⟩`, `K2` centralizes `a`, `K3` normalizes `⟨s⟩`, `K4` fixes a vector;
* `noWitnessFreeQuotient` (`ThWit1`–`ThWit4`): `K1` and `K3` by the witness pattern of `Co₁`
  (`killsWitnessFree_of_witness`, metacyclic tops `S₃` and `7:6`, `noWitnessFreeQuotient_of_killsWitnessFree₂`); `K2` by an
  absolute witness for `O₂(K2)` followed by a relative witness (`killsWitnessFree_of_witness_rel`); `K4` by two
  abelian layers `1 < 2⁴ < 2⁹ = O₂(K4)` (`killsWitnessFree_of_abelian_layer`) followed by a relative witness.

All computations run in `U = (BitMatrix 248)ˣ` by `decide +kernel` (about `1400` packed products in
total); the members are transported from `KU j ≤ U` into `↥ThM` by `Subgroup.subgroupOf`.
The other modules are generated data.

## References

* G. Havas, L. H. Soicher, R. A. Wilson, *A presentation for the Thompson sporadic simple group*,
  Groups and Computation III (1999), de Gruyter 2001, 193–200.
* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.Th248

open TauCeti TauCeti.Sporadic

/-- The member `K j`, as a subgroup of the model `ThM`. -/
def K (j : Fin 4) : Subgroup ↥ThM := (KU j).subgroupOf ThM

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KU_le j)).symm

theorem wit (j : Fin 4) : KillTop ↥(KU j) := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_killTop (equivK j) (wit j)

/-- A generator of `ThM` outside `KU j`. -/
theorem exists_notMem (j : Fin 4) : ∃ g ∈ ThM, g ∉ KU j := by
  fin_cases j
  exacts [⟨Cs, Cs_mem, KU1_ne⟩, ⟨Cb, Cb_mem, KU2_ne⟩, ⟨Ce, Ce_mem, KU3_ne⟩, ⟨Ca, Ca_mem, KU4_ne⟩]

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  obtain ⟨g, hg, hgK⟩ := exists_notMem j
  have hA : (⟨g, hg⟩ : ↥ThM) ∈ K j := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at hA
  exact hgK hA

/-- The join of the triple intersections, as a subgroup of `U`. -/
abbrev SU : Subgroup U := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map ThM.subtype

/-- `SpU` maps into the join of the triple intersections. -/
theorem SpU_le : SpU ≤ SU := by
  refine iSup_le fun i x hx ↦ ?_
  have hx' : ∀ j, j ≠ i → x ∈ KU j := fun j hj ↦ Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hx j) hj
  have hxM : x ∈ ThM := by
    refine KU_le (i + 1) (hx' _ ?_)
    fin_cases i <;> decide
  refine ⟨⟨x, hxM⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hj ↦ ?_), rfl⟩
  rw [K, Subgroup.mem_subgroupOf]
  exact hx' j hj

/-- **The triple intersections generate `ThM`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : ThM ≤ SU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [SpU_le X5_Sp, SpU_le X2_Sp, SpU_le X6_Sp, SpU_le X7_Sp, SpU_le X3_Sp, SpU_le X1_Sp,
      SpU_le X8_Sp, SpU_le X4_Sp])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`Th` carries a four-subgroup family**: `N(3A) = (3 × G₂(3)):2`, `C(2A) = 2¹⁺⁸.A₉`, a subgroup
of order `7056` and `2⁹.L₃(2)` in the `248`-dimensional model `ThM`. -/
noncomputable def fourSubgroupData : FourSubgroupData ↥ThM where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.Th248
