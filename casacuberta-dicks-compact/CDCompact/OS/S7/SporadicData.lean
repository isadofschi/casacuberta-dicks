/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.SporadicData
import CDCompact.OS.Groups
import CDCompact.OS.S5.CosetComplex
import CDCompact.OS.S1.Families
import CDCompact.OS.S1.Defs

/-!
# [OS02, §7]: inductive families, [OS02, Table 5]

The parts of the sporadic data that are phrased with [OS02] notions
(separating families, the counting inequality of [OS02, Lemma 5.2]); the group-theoretic parts
(`p`-bases, carriers, name lists) are in `FiniteSimpleGroups/Data/SporadicData.lean`.

* `IsOSInductiveFamily F`: the families produced by the minimal counterexample argument;
* `SporadicTable5Data G`: the subgroups `K₁, K₂, K₃` of [OS02, Table 5] with the properties used to
  apply [OS02, Prop. 5.4] (fields chosen to feed `OS5.Data54` and `Coset.CountIneq` directly);

## Membership in the family `F`

[OS02, Prop. 7.2] takes a minimal counterexample `G` and `F = {H | X^H ≠ ∅}`, and says that "the
results of Section 6 and Appendix F and the minimality assumption imply `Kᵢ ∈ F`". What this uses
about `F` is recorded in `IsOSInductiveFamily F`: for a proper subgroup `H ∉ F`, reducing the
fixed point free `H`-action on `X` to an essential one (on `X^N`, acyclic) and applying
Theorem A to the smaller group `H/N` gives `N ⊴ H` with `N ∈ F`, `H/N` on the [OS02] list, and the
image in `H/N` of every `S ≤ H` with `S ∈ F` solvable (it is an isotropy group of the essential
`H/N`-action, by the homology equivalences `X^{SN} ≃ X^S`; Theorem A, last clause). The data then
assert `Kᵢ ∈ F` for every such family; for every row of Table 5 (by the [Atl] structure of the
`Kᵢ`) this already holds because no quotient of `Kᵢ` is on the [OS02] list.
-/

open TauCeti
open scoped MatrixGroups

namespace CDCompact

variable {G : Type} [Group G]

/-- **The families produced by the minimal counterexample argument** of [OS02, Prop. 7.2] (see the
module docstring): separating, and every proper subgroup `H ∉ F` has a normal subgroup `N ∈ F`
with `H/N` on the [OS02] list (`IsOSGroup`) such that every `S ≤ H` in `F` has solvable image in
`H/N`. -/
def IsOSInductiveFamily (F : Set (Subgroup G)) : Prop :=
  IsSeparatingFamily F ∧
  ∀ H : Subgroup G, H ≠ ⊤ → H ∉ F →
    ∃ (N : Subgroup G) (_ : (N.subgroupOf H).Normal), N ≤ H ∧ N ∈ F ∧
      IsOSGroup (H ⧸ N.subgroupOf H) ∧
      ∀ S : Subgroup G, S ≤ H → S ∈ F →
        Group.IsSolvable ((S.subgroupOf H).map (QuotientGroup.mk' (N.subgroupOf H)))

/-! ### [OS02, Table 5] -/

/-- **A row of [OS02, Table 5]** ([OS02, proof of Prop. 7.2]; subgroups from [Atl], normalizers of
prime order subgroups from [GLS3, Table 5.3]). Subgroups `K₁, K₂, K₃` with `Kᵢⱼ = Kᵢ ⊓ Kⱼ`,
`K = K₁ ⊓ K₂ ⊓ K₃`, such that:
* `K₂, K₃` are not conjugate to `K₁` (Prop. 5.4, hypothesis);
* each step of `K ⊂ K₁₂ ⊂ K₁ ⊂ G` is maximal and self-normalizing in the next ("In all cases,
  each of the subgroups in the sequence `K ⊆ K₁₂ ⊆ K₁ ⊆ G` is maximal and self-normalizing in
  the next one"), giving (b), (c), (d) of Prop. 5.4;
* (e): `(K₁, K₁₂, K)` and `(K₁, K₁₃, K)` are not `G`-conjugate (for `M₂₂`: distinct parabolics of
  `K₁ ≅ L₃(4)` over one Borel subgroup);
* (a1) or (a2), in the integral form `Coset.CountIneq` of [OS02, Lemma 5.2] (from the column
  `[Kᵢⱼ : K]`; `J₁` uses (a2): `1/7 + 1/2 + 1/2 < 1 + 1/14 + 1/10`);
* no quotient of `Kᵢ` is an `IsOSGroup` ([OS02, p. 49]). That `Kᵢ ∈ F` for every
  `IsOSInductiveFamily` `F` follows (`SporadicTable5Data.mem`, `OS/S7/MemOfNoQuotient.lean`). -/
structure SporadicTable5Data (G : Type) [Group G] [Finite G] where
  K₁ : Subgroup G
  K₂ : Subgroup G
  K₃ : Subgroup G
  not_conj₂ : ∀ g : G, K₂.map (MulAut.conj g).toMonoidHom ≠ K₁
  not_conj₃ : ∀ g : G, K₃.map (MulAut.conj g).toMonoidHom ≠ K₁
  /-- `K₁` is a maximal subgroup of `G`. -/
  isCoatom₁ : IsCoatom K₁
  /-- `K₁₂` is a maximal subgroup of `K₁`. -/
  lt₁₂ : K₁ ⊓ K₂ < K₁
  max₁₂ : ∀ H : Subgroup G, K₁ ⊓ K₂ < H → ¬ H < K₁
  /-- `K` is a maximal subgroup of `K₁₂`. -/
  lt₁₂₃ : K₁ ⊓ K₂ ⊓ K₃ < K₁ ⊓ K₂
  max₁₂₃ : ∀ H : Subgroup G, K₁ ⊓ K₂ ⊓ K₃ < H → ¬ H < K₁ ⊓ K₂
  /-- `N_G(K₁) = K₁`. -/
  normalizer₁ : Subgroup.normalizer (K₁ : Set G) = K₁
  /-- `N_{K₁}(K₁₂) = K₁₂`. -/
  normalizer₁₂ : Subgroup.normalizer ((K₁ ⊓ K₂ : Subgroup G) : Set G) ⊓ K₁ = K₁ ⊓ K₂
  /-- `N_{K₁₂}(K) = K`. -/
  normalizer₁₂₃ :
    Subgroup.normalizer ((K₁ ⊓ K₂ ⊓ K₃ : Subgroup G) : Set G) ⊓ (K₁ ⊓ K₂) = K₁ ⊓ K₂ ⊓ K₃
  /-- (e) of [OS02, Prop. 5.4], in the form of `OS5.Data54.he`. -/
  not_conj_triple : ¬ ∃ g : G, K₁.map (MulAut.conj g).toMonoidHom = K₁ ∧
    (K₁ ⊓ K₃).map (MulAut.conj g).toMonoidHom = K₁ ⊓ K₂ ∧
    (K₁ ⊓ K₂ ⊓ K₃).map (MulAut.conj g).toMonoidHom = K₁ ⊓ K₂ ⊓ K₃
  /-- (a1)/(a2) of [OS02, Prop. 5.4], integral form. -/
  count : OS5.Coset.CountIneq ![K₁, K₂, K₃]
  /-- No quotient of `K₁` is an `IsOSGroup` ([OS02, p. 49], Table 5). -/
  noOSQuotient₁ : ∀ (N : Subgroup K₁) [N.Normal], ¬ IsOSGroup (K₁ ⧸ N)
  /-- No quotient of `K₂` is an `IsOSGroup` ([OS02, p. 49], Table 5). -/
  noOSQuotient₂ : ∀ (N : Subgroup K₂) [N.Normal], ¬ IsOSGroup (K₂ ⧸ N)
  /-- No quotient of `K₃` is an `IsOSGroup` ([OS02, p. 49], Table 5). -/
  noOSQuotient₃ : ∀ (N : Subgroup K₃) [N.Normal], ¬ IsOSGroup (K₃ ⧸ N)

/-! ### Sporadic group data

([OS02, §7], [AS, §6], [Atl]) No sporadic data is assumed. We use
four-subgroup families `FourSubgroupData` ([AS, §6]) in place of the `p`-bases of [OS02, Lemma 7.1].

Everything is proved: `M₂₂`, `HS`, `J₂`, `McL`, `Co₃`, `Suz`, `Co₂`, `Fi₂₂`, `Ru`, `J₄`,
`J₃`, `He`, `Co₁`, `Th`, `O'N`, `HN`, `Ly`, `Fi₂₃` by four-subgroup families (`Fi23253.fourSubgroupData`,
`Ly111.fourSubgroupData`, `HN133.fourSubgroupData`, `J4112.fourSubgroupData`,
`Co124.fourSubgroupData`, `Th248.fourSubgroupData`, `ON154.fourSubgroupData`,
`J380.fourSubgroupData`, `He2058.fourSubgroupData`, `Mathieu.D22.fourSubgroupData`,
`HS100.fourSubgroupData`, `J2100.fourSubgroupData`, `McL275.fourSubgroupData`,
`Co3276.fourSubgroupData`, `Suz1782.fourSubgroupData`, `Co22300.fourSubgroupData`,
`Fi223510.fourSubgroupData`, `Ru4060.fourSubgroupData`); `Fi₂₄'` by a model-free
Coxeter-parabolic family of `D = [A, A]` in TauCeti's Hall–Soicher group `A ≅ Fi₂₄'·2`
(`Fi24.fourSubgroupData`, `Sporadic/Fi24/`); `B` by a model-free Coxeter-parabolic family on
TauCeti's `Y₄₃₃` presentation (`BabyM.fourSubgroupData`, `Sporadic/B/`); the Tits group by a
four-subgroup family
of `[F, F]`, `F = ²F₄(2)` in AxiomMath's adjoint group of type `F₄` (`Tits.fourSubgroupData`, with
`Tits.titsEquiv : TitsGroup ≃* [F, F]`);
the `J₁` row of [OS02, Table 5] (`J1Table5.table5Data`, in an own `1045`-point model); and
`M₁₁, M₁₂, M₂₃, M₂₄` by [OS02, Prop. E.3]. The assembly is `osProp72Fin` (`OS/S7/Prop72.lean`). -/

/-! ### `p`-bases -/

end CDCompact
