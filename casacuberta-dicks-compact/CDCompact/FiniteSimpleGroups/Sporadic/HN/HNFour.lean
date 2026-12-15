/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNInv
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNWit1
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNWit2
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNWit3
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNWit4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for the Harada–Norton group `HN`

`HNM = ⟨Ca, Cb, Cc, Cd, Ct⟩ ≤ (LaneMatrix 5 133)ˣ`: the `133`-dimensional `𝔽₅`-model of the
Harada–Norton group (`HNModel`), onto which TauCeti's presented `HN` (Bray–Curtis,
`hnPresentation`) maps (`exists_surjective_HNM`).

The generators `a, b, c, d, t` of the presentation are split into four groups by the labels
`1 1 | 2 | 3 | 4`: `X = (a, d | b | c | t)`, and each member is *defined* as
`K j = ⟨X_k : lab k ≠ j⟩` (found and checked in GAP):
* `K1 = ⟨b, c, t⟩ = U₃(5):(5:4)` (order `2520000`);
* `K2 = ⟨a, d, c, t⟩ = S₇` (order `5040`);
* `K3 = ⟨a, d, b, t⟩ = (A₇ × A₅).2` (order `302400`);
* `K4 = ⟨a, d, b, c⟩ = 2.HS.2` (order `177408000`).
No order or structure of the members is used in Lean. The four conditions:
* `generate`: every generator of `HNM` is some `X_k`, and `X_k ∈ K j` for `j ≠ lab k`;
* `ne_top`: each `K j` has an invariant violated by a generator of `HNM` (`HNInv`): `K1`
  normalizes `⟨t⟩` (`d` does not); `K2`, `K3` fix row vectors `v2`, `v3` (not fixed by `b`,
  resp. `c`); `K4` centralizes the involution `a²` (`t` does not);
* `noWitnessFreeQuotient` (`HNWit1`–`HNWit4`): an absolute witness kills `H0 = ⟨⟨c0²⟩⟩`
  (`killsWitnessFree_of_witness`; `U₃(5)`, `A₇`, `A₇ × A₅`, `2.HS`); the tops are `5:4`, `C₂`, `C₂`, `C₂`
  (`noWitnessFreeQuotient_of_killsWitnessFree₂`).

All computations run in `U = (LaneMatrix 5 133)ˣ` by `decide +kernel` (about `750` packed products
in the literal modules `HNLit*`, and `19` relators in `HNRel1`, `HNRel2`); the members are
transported from `KU j ≤ U` into `↥HNM` by `Subgroup.subgroupOf`. The other modules are generated
data.

## References

* J. N. Bray, R. T. Curtis, *Monomial modular representations and symmetric generation of the
  Harada–Norton group*, J. Algebra 268 (2003), 723–743.
* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.HN133

open TauCeti TauCeti.Sporadic

/-- The member `K j`, as a subgroup of the model `HNM`. -/
def K (j : Fin 4) : Subgroup ↥HNM := (KU j).subgroupOf HNM

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KU_le j)).symm

theorem wit (j : Fin 4) : KillTop ↥(KU j) := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_killTop (equivK j) (wit j)

/-- A generator of `HNM` outside `KU j`. -/
theorem exists_notMem (j : Fin 4) : ∃ g ∈ HNM, g ∉ KU j := by
  fin_cases j
  exacts [⟨Cd, Cd_mem, KU1_ne⟩, ⟨Cb, Cb_mem, KU2_ne⟩, ⟨Cc, Cc_mem, KU3_ne⟩, ⟨Ct, Ct_mem, KU4_ne⟩]

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  obtain ⟨g, hg, hgK⟩ := exists_notMem j
  have hA : (⟨g, hg⟩ : ↥HNM) ∈ K j := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at hA
  exact hgK hA

/-- The join of the triple intersections, as a subgroup of `U`. -/
abbrev SU : Subgroup U := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map HNM.subtype

/-- `SpU` maps into the join of the triple intersections. -/
theorem SpU_le : SpU ≤ SU := by
  refine iSup_le fun i x hx ↦ ?_
  have hx' : ∀ j, j ≠ i → x ∈ KU j := fun j hj ↦ Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hx j) hj
  have hxM : x ∈ HNM := by
    refine KU_le (i + 1) (hx' _ ?_)
    fin_cases i <;> decide
  refine ⟨⟨x, hxM⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hj ↦ ?_), rfl⟩
  rw [K, Subgroup.mem_subgroupOf]
  exact hx' j hj

/-- **The triple intersections generate `HNM`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : HNM ≤ SU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl)
    exacts [SpU_le X1_Sp, SpU_le X3_Sp, SpU_le X4_Sp, SpU_le X2_Sp, SpU_le X5_Sp])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`HN` carries a four-subgroup family**: `U₃(5):(5:4)`, `S₇`, `(A₇ × A₅).2` and `2.HS.2` in
the `133`-dimensional `𝔽₅`-model `HNM`. -/
noncomputable def fourSubgroupData : FourSubgroupData ↥HNM where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.HN133
