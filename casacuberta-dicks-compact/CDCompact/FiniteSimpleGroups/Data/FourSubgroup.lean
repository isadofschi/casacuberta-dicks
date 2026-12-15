/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.FiniteSimpleGroups.WitnessFree.Defs

/-!
# Four-subgroup families ([AS, (6.1)])

`FourSubgroupData G`, the input of [OS02, Prop. E.1] used for the sporadic groups. It
is kept apart from `SporadicData.lean`: the proved families (`Sporadic/*/…Four.lean`) import
only this file.
-/

namespace CDCompact

/-! ### Four-subgroup families ([AS, (6.1)], [OS02, Prop. E.1]) -/

/-- **A four-subgroup family** in the sense of [AS, (6.1)], specialized to `n = 4`, the input of
[OS02, Prop. E.1] (`fourSubgroupCriterion`): four proper subgroups `K₀, …, K₃` none of whose
quotients is witness-free simple (`IsWitnessFreeSimple`; so they lie in every
`IsOSInductiveFamily`, `mem_of_noWitnessFreeQuotient`) whose triple
intersections `⋂_{j ≠ i} K_j` generate `G`. Since `⋂_{j ≠ i} K_j ≤ K_l` for `i ≠ l`, any three of
the triple intersections generate a subgroup of some `K_l`, which has a fixed point, so `G` has
one (`hasFixedPoints2Fin_of_four`).

Literature ([AS] = Aschbacher–Segev, Proc. LMS 67 (1993), §6):
* (6.4): `J₄, Co₁, Co₂, Fi₂₄', B, M`, four members of the residually connected `p`-local
  geometry (maximal overgroups of a Sylow subgroup, [A2]);
* (6.5)/(6.8)/(6.9): vertex stabilizers `G_x` (`x ∈ Y`, `|Y| = 4`) in the rank-3 or
  2-transitive actions of `Co₃` (276 points), `McL, Suz, Fi₂₂, Fi₂₃` (rank 3);
* (6.18): `Ly`, three normalizers of non-3-central subgroups of order 3, and `C(t) = 2·A₁₁`.

The [AS] members for these twelve groups have no witness-free simple quotient: their nonabelian
composition factors are Lie type of rank ≥ 2, `A_n` (`n ≥ 6`), `L₂(7)`, `L₂(9)` or sporadic, and
each of these contains a witness.
Vertex families are verified with GAP for `McL, Suz, Co₃, Co₂, Fi₂₂`. -/
structure FourSubgroupData (G : Type) [Group G] where
  K : Fin 4 → Subgroup G
  ne_top : ∀ i, K i ≠ ⊤
  /-- No quotient of `K i` is witness-free simple. -/
  noWitnessFreeQuotient :
    ∀ i (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N)
  /-- [AS, (6.1)(3)]: the triple intersections generate `G`. -/
  generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤

end CDCompact
