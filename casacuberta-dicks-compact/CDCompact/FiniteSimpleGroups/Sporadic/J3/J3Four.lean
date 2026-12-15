/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J3.J3Inv
import CDCompact.FiniteSimpleGroups.Sporadic.J3.J3Wit
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for `J₃` (vertex type, witness route)

`J3M = ⟨pA, pB⟩ ≤ (BitMatrix 80)ˣ`: the `80`-dimensional `𝔽₂`-model of the third Janko group
(`J3Model`), onto which TauCeti's presented `J₃` maps (`exists_surjective_J3M`).

The witness-route family: four
involutions `X = {h1, …, h4}` and the members `K j = ⟨h_i : i ≠ j⟩`, each the stabilizer
`L₂(16):2` of a point of the `6156`-point action (found and checked in GAP; not used here: no order
or structure of the members enters). The four conditions:
* `generate`: `a, b` are words in `X` (`J3Base`), and `h_i ∈ K j` for `j ≠ i`, so the triple
  intersections contain `X`;
* `ne_top`: `K j` preserves a `16`-dimensional subspace that `a` moves (`J3Inv`);
* `noWitnessFreeQuotient`: `K j = ⟨z, r⟩ ⊔ ⟨g⟩` with `g² = 1`, where `⟨z, r⟩` dies in every witness-free simple quotient
  (`killsWitnessFree_of_witness`, data in `J3Wit`), so a witness-free simple quotient would have order `≤ 2`
  (`noWitnessFreeQuotient_of_killsWitnessFree`).

All computations run in `U = (BitMatrix 80)ˣ` by `decide +kernel`; the members are transported
from `KU j ≤ U` into `↥J3M` by `Subgroup.subgroupOf`. The other modules are generated data.
-/

namespace CDCompact.J380

open TauCeti TauCeti.Sporadic

/-- The member `K j`, as a subgroup of the model `J3M`. -/
def K (j : Fin 4) : Subgroup ↥J3M := (KU j).subgroupOf J3M

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KU_le j)).symm

theorem wit (j : Fin 4) : ∃ (H : Subgroup ↥(KU j)) (g : ↥(KU j)), KillsWitnessFree H ∧
    H ⊔ Subgroup.closure {g} = ⊤ ∧ g ^ 2 ∈ H := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

/-- Witness data transported along an isomorphism give no witness-free simple quotient. -/
theorem noWitnessFreeQuotient_of_wit {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    (h : ∃ (H : Subgroup G) (g : G), KillsWitnessFree H ∧ H ⊔ Subgroup.closure {g} = ⊤ ∧ g ^ 2 ∈ H) :
    ∀ (N : Subgroup G') [N.Normal], ¬ IsWitnessFreeSimple (G' ⧸ N) := by
  obtain ⟨H, g, hk, htop, hg⟩ := h
  refine noWitnessFreeQuotient_of_killsWitnessFree (H.map e.toMonoidHom) (e g) ?_ ?_ ?_
  · rw [show Subgroup.closure {e g} = (Subgroup.closure {g}).map e.toMonoidHom by
      rw [MonoidHom.map_closure, Set.image_singleton]; rfl, ← Subgroup.map_sup, htop,
      Subgroup.map_top_of_surjective _ e.surjective]
  · rw [← map_pow]
    exact Subgroup.mem_map_of_mem _ hg
  · intro Q _ hQ ψ hψ
    rw [Subgroup.map_map]
    exact hk Q hQ (ψ.comp e.toMonoidHom) (hψ.comp e.surjective)

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_wit (equivK j) (wit j)

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  have hA : (⟨pA, pA_mem⟩ : ↥J3M) ∈ K j := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at hA
  exact KU_ne j hA

/-- The join of the triple intersections, as a subgroup of `U`. -/
abbrev SU : Subgroup U := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map J3M.subtype

theorem h1_S : h1 ∈ SU :=
  ⟨⟨h1, h1_mem⟩, Subgroup.mem_iSup_of_mem 0 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2
    fun hj ↦ Subgroup.mem_subgroupOf.2 (by fin_cases j; exacts [absurd rfl hj, h1_K2, h1_K3, h1_K4]),
    rfl⟩

theorem h2_S : h2 ∈ SU :=
  ⟨⟨h2, h2_mem⟩, Subgroup.mem_iSup_of_mem 1 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2
    fun hj ↦ Subgroup.mem_subgroupOf.2 (by fin_cases j; exacts [h2_K1, absurd rfl hj, h2_K3, h2_K4]),
    rfl⟩

theorem h3_S : h3 ∈ SU :=
  ⟨⟨h3, h3_mem⟩, Subgroup.mem_iSup_of_mem 2 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2
    fun hj ↦ Subgroup.mem_subgroupOf.2 (by fin_cases j; exacts [h3_K1, h3_K2, absurd rfl hj, h3_K4]),
    rfl⟩

theorem h4_S : h4 ∈ SU :=
  ⟨⟨h4, h4_mem⟩, Subgroup.mem_iSup_of_mem 3 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2
    fun hj ↦ Subgroup.mem_subgroupOf.2 (by fin_cases j; exacts [h4_K1, h4_K2, h4_K3, absurd rfl hj]),
    rfl⟩

/-- **The triple intersections generate `J3M`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hle : J3M ≤ SU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl)
    exacts [pA_mem_of h1_S h2_S h3_S h4_S, pB_mem_of h1_S h2_S h3_S h4_S])
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`J₃` carries a four-subgroup family**: four point stabilizers `L₂(16):2` of the
`6156`-point action, in the `80`-dimensional model `J3M`. -/
noncomputable def fourSubgroupData : FourSubgroupData ↥J3M where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.J380
