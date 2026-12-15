/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.LieBasicsProof
import CDCompact.Shared.Geometry.Lie.ULModel

/-!
# The unitary group `UL m` as a compact connected Lie group

* the scoped instance bundle for `UL m` (charts, Lie group, path connectedness; activate with
  `open scoped CDCompact.ULInst` and `open scoped Matrix.Norms.Operator`);
* `toUL`, `ofUL`: transport of a representation along `U m ≃* UL m`;
* `centralizer_UL_isPathConnected`: centralizers of subsets of `UL m` are path connected.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

noncomputable section

/-! ### Instance bundle -/

namespace ULInst

scoped instance instChartedSpace (m : ℕ) : ChartedSpace (ULModel m) (UL m) := ULChartedSpace m

scoped instance instLieGroup (m : ℕ) : LieGroup (ULI m) ∞ (UL m) := ULLieGroup m

scoped instance instPathConnectedSpace (m : ℕ) : PathConnectedSpace (UL m) :=
  pathConnectedSpace_UL m

scoped instance instConnectedSpace (m : ℕ) : ConnectedSpace (UL m) :=
  haveI := pathConnectedSpace_UL m
  inferInstance

end ULInst

open scoped ULInst

example (m : ℕ) : T2Space (UL m) := inferInstance
example (m : ℕ) : IsTopologicalGroup (UL m) := inferInstance
example (m : ℕ) : CompactSpace (UL m) := inferInstance
example (m : ℕ) : PathConnectedSpace (UL m) := inferInstance
example (m : ℕ) : ConnectedSpace (UL m) := inferInstance
example (m : ℕ) : LieGroup (ULI m) ∞ (UL m) := inferInstance

/-! ### `toUL`, `ofUL` -/

variable {G : Type} [Group G] {m : ℕ}

/-- `ρU ↦ ρL`. -/
def toUL (ρ : G →* U m) : G →* UL m := (ULEquiv m).toMonoidHom.comp ρ

/-- The inverse direction. -/
def ofUL (ρ : G →* UL m) : G →* U m := (ULEquiv m).symm.toMonoidHom.comp ρ

@[simp] lemma toUL_apply (ρ : G →* U m) (g : G) : toUL ρ g = ULEquiv m (ρ g) := rfl
@[simp] lemma ofUL_apply (ρ : G →* UL m) (g : G) : ofUL ρ g = (ULEquiv m).symm (ρ g) := rfl
@[simp] lemma ofUL_toUL (ρ : G →* U m) : ofUL (toUL ρ) = ρ := by
  ext g; simp
@[simp] lemma toUL_ofUL (ρ : G →* UL m) : toUL (ofUL ρ) = ρ := by
  ext g; simp

end

/-! ### Centralizers in `UL m` -/

/-- Centralizers of subsets of `UL m` are path connected (transported from
`centralizersPathConnectedU` along `U m ≃* UL m`). -/
theorem centralizer_UL_isPathConnected {m : ℕ} (S : Set (UL m)) :
    IsPathConnected (Set.centralizer S) := by
  have h := centralizersPathConnectedU m ((ULEquiv m) ⁻¹' S)
  have himg : (ULEquiv m) '' Set.centralizer ((ULEquiv m) ⁻¹' S) = Set.centralizer S := by
    ext x
    simp only [Set.mem_image, Set.mem_centralizer_iff, Set.mem_preimage]
    constructor
    · rintro ⟨y, hy, rfl⟩ s hs
      obtain ⟨t, rfl⟩ := (ULEquiv m).surjective s
      rw [← map_mul, ← map_mul, hy t hs]
    · intro hx
      refine ⟨(ULEquiv m).symm x, fun s hs => ?_, by simp⟩
      apply (ULEquiv m).injective
      rw [map_mul, map_mul, MulEquiv.apply_symm_apply]
      exact hx _ hs
  rw [← himg]
  exact h.image (continuous_ULEquiv m)

end CDCompact
