/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Mem
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Gen
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Inv
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Wit1
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Wit2
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Wit3
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Wit4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import CDCompact.FiniteSimpleGroups.WitnessFree.Witness

/-!
# A four-subgroup family for `Co₁` ([AS, (6.4)])

`Co1M = ⟨Ca, …, Ch⟩ ≤ (BitMatrix 24)ˣ`: the `24`-dimensional `𝔽₂`-model of the first Conway group
(`Co1Model`), onto which TauCeti's presented `Co₁` maps (`exists_surjective_Co1M`).

The family is the `2`-local geometry of [AS, (6.4)] for `Co₁`: the members are
`G1 = 2¹¹:M₂₄`, `G2 = C(z) = 2¹⁺⁸.O₈⁺(2)`, `G3 = N(V) = 2²⁺¹²:(A₈ × S₃)` and
`G4 = N(U) = 2⁴⁺¹².(S₃ × 3S₆)` (ATLAS maximal subgroups 3, 5, 8, 9), the four maximal `2`-local
overgroups of a Borel subgroup of order `2²¹·3`. In Lean each member is *defined* as
`K j = ⟨X_k : lab k ≠ j⟩`, where `X` = twelve generators of the triple intersections `H_i`
(found and checked in GAP); no order or structure of
the members is used. The four conditions:
* `generate`: `a, …, h` are words in the `X` (`Co1Gen`), and `X_k ∈ K j` for `j ≠ lab k`;
* `ne_top`: each `K j` has an invariant violated by `a` (`Co1Inv`): a fixed vector, a centralized
  involution, a normalized `2²` and a normalized `2⁴`;
* `noWitnessFreeQuotient`: each `K j` contains `c` of order `4` inverted by an involution `t` and `q` of
  order `3`, such that `H = ⟨⟨p, q⟩⟩` (with `c = [p, q]`, resp. `p = c²` in `K4`) lies in the
  normal closures of `c²` and of `q`, so `H` dies in every witness-free simple quotient (`killsWitnessFree_of_witness`);
  `K j = H ⊔ ⟨x, y⟩` with `x^m, y^n, y x y⁻¹ x^{-k} ∈ H` and `m n < 60` (`K1 = K2 = H`;
  `K3 / H ≅ S₃`; `K4 / H ≅ D₁₂`), so a witness-free simple quotient would be metacyclic of order `< 60`
  (`noWitnessFreeQuotient_of_killsWitnessFree₂`) (`Co1Wit1`–`Co1Wit4`).

All computations run in `U = (BitMatrix 24)ˣ` by `decide +kernel` (about `6100` packed products in
total); the members are transported from `KU j ≤ U` into `↥Co1M` by `Subgroup.subgroupOf`.
The other modules are generated data.

## References

* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.Co124

open TauCeti TauCeti.Sporadic

/-- The member `K j`, as a subgroup of the model `Co1M`. -/
def K (j : Fin 4) : Subgroup ↥Co1M := (KU j).subgroupOf Co1M

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KU_le j)).symm

theorem wit (j : Fin 4) : TopWitness ↥(KU j) := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

/-- Witness data transported along an isomorphism give no witness-free simple quotient. -/
theorem noWitnessFreeQuotient_of_wit {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    (h : TopWitness G) : ∀ (N : Subgroup G') [N.Normal], ¬ IsWitnessFreeSimple (G' ⧸ N) := by
  obtain ⟨H, x, y, m, n, k, ⟨c, t, r, hc, ht, htc, hr, h1, h2⟩, htop, hx, hy, hyx, hmn, hm, hn⟩ := h
  have hk : KillsWitnessFree H := killsWitnessFree_of_witness H c t r hc ht htc hr h1 h2
  refine noWitnessFreeQuotient_of_killsWitnessFree₂ (k := k) (H.map e.toMonoidHom) (e x) (e y) ?_ ?_ ?_ ?_ hmn hm hn ?_
  · rw [show Subgroup.closure {e x, e y} = (Subgroup.closure {x, y}).map e.toMonoidHom by
      rw [MonoidHom.map_closure, Set.image_pair]; rfl, ← Subgroup.map_sup, htop,
      Subgroup.map_top_of_surjective _ e.surjective]
  · rw [← map_pow]
    exact Subgroup.mem_map_of_mem _ hx
  · rw [← map_pow]
    exact Subgroup.mem_map_of_mem _ hy
  · rw [show e y * e x * (e y)⁻¹ * (e x ^ k)⁻¹ = e.toMonoidHom (y * x * y⁻¹ * (x ^ k)⁻¹) by simp]
    exact Subgroup.mem_map_of_mem _ hyx
  · intro Q _ hQ ψ hψ
    rw [Subgroup.map_map]
    exact hk Q hQ (ψ.comp e.toMonoidHom) (hψ.comp e.surjective)

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_wit (equivK j) (wit j)

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  have hA : (⟨Ca, Ca_mem⟩ : ↥Co1M) ∈ K j := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at hA
  exact KU_ne j hA

/-- The join of the triple intersections, as a subgroup of `U`. -/
abbrev SU : Subgroup U := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map Co1M.subtype

/-- `SpU` maps into the join of the triple intersections. -/
theorem SpU_le : SpU ≤ SU := by
  refine iSup_le fun i x hx ↦ ?_
  have hx' : ∀ j, j ≠ i → x ∈ KU j := fun j hj ↦ Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hx j) hj
  have hxM : x ∈ Co1M := by
    refine KU_le (i + 1) (hx' _ ?_)
    fin_cases i <;> decide
  refine ⟨⟨x, hxM⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hj ↦ ?_), rfl⟩
  rw [K, Subgroup.mem_subgroupOf]
  exact hx' j hj

/-- **The triple intersections generate `Co1M`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : Co1M ≤ SU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [SpU_le Ca_Sp, SpU_le Cb_Sp, SpU_le Cc_Sp, SpU_le Cd_Sp, SpU_le Ce_Sp, SpU_le Cf_Sp,
      SpU_le Cg_Sp, SpU_le Ch_Sp])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`Co₁` carries a four-subgroup family** ([AS, (6.4)]): the `2`-local geometry `2¹¹:M₂₄`,
`2¹⁺⁸.O₈⁺(2)`, `2²⁺¹²:(A₈ × S₃)`, `2⁴⁺¹².(S₃ × 3S₆)` in the `24`-dimensional model `Co1M`. -/
noncomputable def fourSubgroupData : FourSubgroupData ↥Co1M where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.Co124
