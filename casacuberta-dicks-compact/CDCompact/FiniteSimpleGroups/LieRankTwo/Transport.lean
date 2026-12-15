/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.HigherRankData

/-!
# Transport of `RankTwoParabolicData` along surjections

If `f : G →* G'` is surjective, mapping every subgroup of a `RankTwoParabolicData G` along `f`
gives a `RankTwoParabolicData G'`: images of nilpotent groups are nilpotent, `map` preserves
`≤ normalizer`, `⊔`, `⨆` and (by surjectivity) `⊤`. Used for `SL_n(𝔽_q) ↠ PSL_n(𝔽_q)` and for
isomorphisms onto TauCeti carriers.
-/

namespace CDCompact.RankTwoParabolicData

variable {G G' : Type} [Group G] [Group G']

/-- **Transport along a surjective homomorphism.** -/
def map (D : RankTwoParabolicData G) (f : G →* G') (hf : Function.Surjective f) :
    RankTwoParabolicData G' where
  U i := (D.U i).map f
  V i := (D.V i).map f
  L i := (D.L i).map f
  nilpotent_U i := by
    have := D.nilpotent_U i
    exact Group.nilpotent_of_surjective (f.subgroupMap (D.U i)) (f.subgroupMap_surjective _)
  nilpotent_V i := by
    have := D.nilpotent_V i
    exact Group.nilpotent_of_surjective (f.subgroupMap (D.V i)) (f.subgroupMap_surjective _)
  L_le_normalizer_U i := (Subgroup.map_mono (D.L_le_normalizer_U i)).trans (Subgroup.le_normalizer_map f)
  L_le_normalizer_V i := (Subgroup.map_mono (D.L_le_normalizer_V i)).trans (Subgroup.le_normalizer_map f)
  sup_U_V i := by rw [← Subgroup.map_sup, D.sup_U_V i, Subgroup.map_top_of_surjective f hf]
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

/-- Transport along a group isomorphism. -/
def ofMulEquiv (D : RankTwoParabolicData G) (e : G ≃* G') : RankTwoParabolicData G' :=
  D.map e.toMonoidHom e.surjective

end CDCompact.RankTwoParabolicData
