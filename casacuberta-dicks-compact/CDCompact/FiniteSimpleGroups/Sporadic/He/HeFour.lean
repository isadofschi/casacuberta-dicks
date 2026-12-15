/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeInv
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeK1
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeK2
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeK3
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeK4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup

/-!
# A four-subgroup family for `He`

`He = ⟨He.a, He.b⟩ ≤ Perm (Fin 2058)`: TauCeti's permutation model of the Held group
(`TauCeti.Sporadic.He`, onto which the presented group maps by `exists_surjective_He`).

The family is a witness-route variant of [AS, (6.15)]: `G1 = N(A1) = 2⁶:3S₆`,
`G2 = N(B) = 2²·L₃(4)·S₃`,
`G3 = Stab(87) = S₄(4):2` and `G4 = N(P)` of order `1728`. In Lean each member is *defined* as
`K j = ⟨X_k : X_k has a label ≠ j⟩`, where `X1, …, X9` generate the triple intersections (found and
checked in GAP); no order or structure of the members is used. The four conditions:
* `generate`: `He.a⁻¹, He.b⁻¹` are words of `15` and `17` letters in the `X` (`HeTables`), and each
  `X_k` lies in the members `K j`, `j ≠ lab k`;
* `ne_top`: each `K j` preserves a set of `6`, `21`, `1` or `9` points that `He.a` moves (`HeInv`);
* `noWitnessFreeQuotient` (`HeK1`–`HeK4`): a witness `c, t, r` (`c⁴ = t² = 1`, `t c t⁻¹ = c⁻¹`, `r³ = 1`)
  kills a subgroup `W` lying in the normal closures of `c²` and of `r` (`killsWitnessFree_of_witness`); for
  `K4` a second, relative witness kills `W1 ⊇ W0` modulo `W0` (`killsWitnessFree_of_witness_rel`). `K j` is
  `W` extended by `C₂` (`K1`, `K3`) or by a metacyclic `S₃` (`K2`, `K4`), so a witness-free simple quotient would
  have order `< 60` (`noWitnessFreeQuotient_of_killsWitnessFree₂`).

All computations are `decide +kernel` identities between packed permutation tables of degree
`2058` (`HeWit` transports them into the subgroups). The GAP elements `g` are transcribed as the
Lean permutations `g⁻¹`, so that the GAP-order certificate words hold letter by letter in Lean
(the tables `HeTables`, `HeInv`, `HeK1`–`HeK4` are generated data).

## References

* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.He2058

open TauCeti TauCeti.Sporadic Equiv

/-- The members in `Perm (Fin 2058)`. -/
def KP : Fin 4 → Subgroup (Perm (Fin 2058)) := ![K1P, K2P, K3P, K4P]

theorem KP_le (j : Fin 4) : KP j ≤ He := by
  fin_cases j
  exacts [K1P_le, K2P_le, K3P_le, K4P_le]

/-- The four members, as subgroups of the model `He`. -/
noncomputable def K (j : Fin 4) : Subgroup He := (KP j).subgroupOf He

/-- `KP j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KP j ≃* K j :=
  (Subgroup.subgroupOfEquivOfLe (KP_le j)).symm

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) := by
  fin_cases j
  exacts [noWitnessFreeQuotient_K1 (equivK 0), noWitnessFreeQuotient_K2 (equivK 1), noWitnessFreeQuotient_K3 (equivK 2),
    noWitnessFreeQuotient_K4 (equivK 3)]

theorem mem_K_iff {j : Fin 4} {x : Perm (Fin 2058)} (hx : x ∈ He) :
    (⟨x, hx⟩ : He) ∈ K j ↔ x ∈ KP j :=
  Subgroup.mem_subgroupOf

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  have ha : Ga ∈ KP j := (mem_K_iff Ga_mem).1 (by rw [h]; exact Subgroup.mem_top _)
  fin_cases j
  exacts [Ga_not_K1P ha, Ga_not_K2P ha, Ga_not_K3P ha, Ga_not_K4P ha]

/-- An element of `He` lying in every `KP j`, `j ≠ i`, lies in the join of the triple
intersections. -/
theorem mem_join {x : Perm (Fin 2058)} (hx : x ∈ He) (i : Fin 4) (h : ∀ j, j ≠ i → x ∈ KP j) :
    x ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
  ⟨⟨x, hx⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦
    (mem_K_iff hx).2 (h j hj)), rfl⟩

/-- **The triple intersections generate `He`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have h1 : X1 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X1_mem 0 fun j hj ↦ by fin_cases j; exacts [(hj rfl).elim, X1_K2, X1_K3, X1_K4]
  have h2 : X2 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X2_mem 0 fun j hj ↦ by fin_cases j; exacts [(hj rfl).elim, X2_K2, X2_K3, X2_K4]
  have h3 : X3 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X3_mem 0 fun j hj ↦ by fin_cases j; exacts [(hj rfl).elim, X3_K2, X3_K3, X3_K4]
  have h4 : X4 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X4_mem 0 fun j hj ↦ by fin_cases j; exacts [(hj rfl).elim, X4_K2, X4_K3, X4_K4]
  have h5 : X5 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X5_mem 1 fun j hj ↦ by fin_cases j; exacts [X5_K1, (hj rfl).elim, X5_K3, X5_K4]
  have h6 : X6 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X6_mem 2 fun j hj ↦ by fin_cases j; exacts [X6_K1, X6_K2, (hj rfl).elim, X6_K4]
  have h7 : X7 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X7_mem 3 fun j hj ↦ by fin_cases j; exacts [X7_K1, X7_K2, X7_K3, (hj rfl).elim]
  have h8 : X8 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X8_mem 3 fun j hj ↦ by fin_cases j; exacts [X8_K1, X8_K2, X8_K3, (hj rfl).elim]
  have h9 : X9 ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype :=
    mem_join X9_mem 3 fun j hj ↦ by fin_cases j; exacts [X9_K1, X9_K2, X9_K3, (hj rfl).elim]
  have hle : ∀ x ∈ He, x ∈ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map He.subtype := by
    intro x hx
    rw [He_def] at hx
    refine (Subgroup.closure_le _).2 ?_ hx
    simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
    rw [← Ga_eq_a, ← Gb_eq_b, ← inv_inv Ga, ← inv_inv Gb]
    exact ⟨inv_mem (mem_of_eq Ga_inv_eq (by he_mem [h1, h2, h3, h4, h5, h6, h7, h8, h9])),
      inv_mem (mem_of_eq Gb_inv_eq (by he_mem [h1, h2, h3, h4, h5, h6, h7, h8, h9]))⟩
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hle x x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`He` carries a four-subgroup family**: `2⁶:3S₆`, `2²·L₃(4)·S₃`, `S₄(4):2` and a
`{2,3}`-group of order `1728` (the witness-route family), in TauCeti's `2058`-point
model. -/
noncomputable def fourSubgroupData : FourSubgroupData He where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.He2058
