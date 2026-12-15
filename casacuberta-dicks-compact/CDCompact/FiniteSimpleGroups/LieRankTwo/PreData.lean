/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.HigherRankData

/-!
# Parabolic pre-data: generation `⟨U_J, V_J⟩ = G` from simplicity

`RankTwoPreData G` has all fields of `RankTwoParabolicData G` except `sup_U_V`, which is replaced
by the weaker `U_J ⊔ V_J ⊔ L_J = G` (the parabolic data "fill" `G`). Then:
* `RankTwoPreData.map` transports pre-data along a surjective homomorphism (as
  `RankTwoParabolicData.map` does);
* `RankTwoPreData.toData`: if `G` is simple and every `U_J ⊔ V_J` is nontrivial, the pre-data
  is parabolic data. This is the argument of [OS02, Lemma D.2]: `N = U_J ⊔ V_J` is normalized by
  `U_J`, `V_J` (it contains them) and `L_J` (which normalizes both), so its normalizer contains
  `U_J ⊔ V_J ⊔ L_J = G`; hence `N` is normal and nontrivial, so `N = G`.

This replaces a matrix proof that the two opposite radicals generate the group.
-/

namespace CDCompact

/-- `RankTwoParabolicData` with `U ⊔ V = ⊤` weakened to `U ⊔ V ⊔ L = ⊤`. -/
structure RankTwoPreData (G : Type) [Group G] where
  /-- `U_{J_i}`. -/
  U : Fin 2 → Subgroup G
  /-- `V_{J_i}`. -/
  V : Fin 2 → Subgroup G
  /-- `L_{J_i}`. -/
  L : Fin 2 → Subgroup G
  nilpotent_U : ∀ i, Group.IsNilpotent (U i)
  nilpotent_V : ∀ i, Group.IsNilpotent (V i)
  L_le_normalizer_U : ∀ i, L i ≤ Subgroup.normalizer (U i : Set G)
  L_le_normalizer_V : ∀ i, L i ≤ Subgroup.normalizer (V i : Set G)
  /-- `U_J ⊔ V_J ⊔ L_J = G`. -/
  sup_U_V_L : ∀ i, U i ⊔ V i ⊔ L i = ⊤
  /-- `H₁⁺, H₁⁻, H₂⁺, H₂⁻`. -/
  H : Fin 4 → Subgroup G
  triple_le : ∀ k : Fin 4, ∃ i : Fin 2,
    (⨆ (j : Fin 4) (_ : j ≠ k), H j) ≤ U i ⊔ L i ∨ (⨆ (j : Fin 4) (_ : j ≠ k), H j) ≤ V i ⊔ L i
  iSup_H : (⨆ k, H k) = ⊤

namespace RankTwoPreData

variable {G G' : Type} [Group G] [Group G']

/-- **Transport along a surjective homomorphism.** -/
def map (D : RankTwoPreData G) (f : G →* G') (hf : Function.Surjective f) :
    RankTwoPreData G' where
  U i := (D.U i).map f
  V i := (D.V i).map f
  L i := (D.L i).map f
  nilpotent_U i := by
    have := D.nilpotent_U i
    exact Group.nilpotent_of_surjective (f.subgroupMap (D.U i)) (f.subgroupMap_surjective _)
  nilpotent_V i := by
    have := D.nilpotent_V i
    exact Group.nilpotent_of_surjective (f.subgroupMap (D.V i)) (f.subgroupMap_surjective _)
  L_le_normalizer_U i :=
    (Subgroup.map_mono (D.L_le_normalizer_U i)).trans (Subgroup.le_normalizer_map f)
  L_le_normalizer_V i :=
    (Subgroup.map_mono (D.L_le_normalizer_V i)).trans (Subgroup.le_normalizer_map f)
  sup_U_V_L i := by
    rw [← Subgroup.map_sup, ← Subgroup.map_sup, D.sup_U_V_L i, Subgroup.map_top_of_surjective f hf]
  H k := (D.H k).map f
  triple_le k := by
    obtain ⟨i, h⟩ := D.triple_le k
    have e : (⨆ (j : Fin 4) (_ : j ≠ k), (D.H j).map f) =
        (⨆ (j : Fin 4) (_ : j ≠ k), D.H j).map f := by
      simp only [Subgroup.map_iSup]
    refine ⟨i, ?_⟩
    rw [e, ← Subgroup.map_sup, ← Subgroup.map_sup]
    exact h.imp (fun h => Subgroup.map_mono h) (fun h => Subgroup.map_mono h)
  iSup_H := by rw [← Subgroup.map_iSup, D.iSup_H, Subgroup.map_top_of_surjective f hf]

/-- `U_J ⊔ V_J` is normal: it is normalized by `U_J`, `V_J`, `L_J`, which generate `G`. -/
theorem normal_sup (D : RankTwoPreData G) (i : Fin 2) : (D.U i ⊔ D.V i).Normal := by
  rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff, ← D.sup_U_V_L i]
  refine sup_le (sup_le ?_ ?_) ?_
  · exact le_sup_left.trans Subgroup.le_normalizer
  · exact le_sup_right.trans Subgroup.le_normalizer
  · exact (le_inf (D.L_le_normalizer_U i) (D.L_le_normalizer_V i)).trans
      (Subgroup.inf_normalizer_le_normalizer_sup _ _)

/-- **Pre-data on a simple group is parabolic data**, once each `U_J ⊔ V_J` is nontrivial. -/
def toData [IsSimpleGroup G] (D : RankTwoPreData G) (hne : ∀ i, D.U i ⊔ D.V i ≠ ⊥) :
    RankTwoParabolicData G where
  U := D.U
  V := D.V
  L := D.L
  nilpotent_U := D.nilpotent_U
  nilpotent_V := D.nilpotent_V
  L_le_normalizer_U := D.L_le_normalizer_U
  L_le_normalizer_V := D.L_le_normalizer_V
  sup_U_V i := by
    have := D.normal_sup i
    exact (IsSimpleGroup.eq_bot_or_eq_top_of_normal (D.U i ⊔ D.V i)).resolve_left (hne i)
  H := D.H
  triple_le := D.triple_le
  iSup_H := D.iSup_H

end RankTwoPreData

end CDCompact
