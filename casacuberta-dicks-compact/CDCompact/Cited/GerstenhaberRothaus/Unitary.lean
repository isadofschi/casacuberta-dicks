/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Defs
import CDCompact.Shared.Geometry.Lie.UnitaryManifold
import TauCeti.Analysis.Matrix.UnitaryGroup.Connected
import TauCeti.Geometry.Manifold.Algebra.LieGroup
import TauCeti.Geometry.Manifold.Morse.Inequalities
import TauCeti.Geometry.Manifold.Morse.Generic.Inequalities

/-!
# Gerstenhaber–Rothaus: the Lie group `U(m)` and its powers

Finite type rational homology of `U m` and `Fin n → U m` (from a Morse function, on the Lie group
structure of `Shared/Geometry/Lie/UnitaryManifold.lean`) and the default-topology charts on
`Fin n → U m`, packaged for the general top-degree theorem.
-/

open CategoryTheory MonoidalCategory
open scoped Manifold ContDiff Matrix

namespace CDCompact.GR

section Top

example (m : ℕ) : PathConnectedSpace (U m) := inferInstance
example (m : ℕ) : T2Space (U m) := inferInstance
example (m n : ℕ) : CompactSpace (Fin n → U m) := inferInstance
example (m n : ℕ) : PathConnectedSpace (Fin n → U m) := inferInstance
example (m n : ℕ) : T2Space (Fin n → U m) := inferInstance
example (m n : ℕ) : IsTopologicalGroup (Fin n → U m) := inferInstance

end Top

section Mfd

attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField
open scoped Matrix.Norms.Operator
open scoped CDCompact.UInst

noncomputable section

theorem finiteTypeQ_pi_aux (n m : ℕ) : FiniteTypeQ (TopCat.of (Fin n → U m)) := by
  haveI := ULieGroup m
  haveI := UPiIsManifold n m
  haveI : CompactSpace (U m) := (ULHomeo m).symm.compactSpace
  haveI : T2Space (U m) := (ULHomeo m).isEmbedding.t2Space
  obtain ⟨g, hg, -⟩ := TauCeti.exists_isMorse_isRegularValue_sublevel_eq
    (I := ModelWithCorners.pi fun _ : Fin n => ULI m) (M := Fin n → U m) (f := fun _ => (0 : ℝ))
    contMDiff_const (continuous_const.isProperMap) one_pos (∅ : Finset ℝ) (by simp)
  intro p
  exact hg.finite_singularHomology (k := ℚ) (𝟙_ (ModuleCat.{0} ℚ)) p

theorem finiteTypeQ_U_aux (m : ℕ) : FiniteTypeQ (TopCat.of (U m)) := by
  haveI := ULieGroup m
  haveI : CompactSpace (U m) := (ULHomeo m).symm.compactSpace
  haveI : T2Space (U m) := (ULHomeo m).isEmbedding.t2Space
  obtain ⟨g, hg, -⟩ := TauCeti.exists_isMorse_isRegularValue_sublevel_eq
    (I := ULI m) (M := U m) (f := fun _ => (0 : ℝ))
    contMDiff_const (continuous_const.isProperMap) one_pos (∅ : Finset ℝ) (by simp)
  intro p
  exact hg.finite_singularHomology (k := ℚ) (𝟙_ (ModuleCat.{0} ℚ)) p

end

end Mfd

/-! ### Default-topology interface -/

open scoped UInst in
/-- Charts on `Fin n → U m` for the default topology. -/
noncomputable def piChartsU (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) :=
  UPiChartedSpace n m

/-- `FiniteTypeQ` for `U m`, default topology. -/
theorem finiteTypeQ_U (m : ℕ) : FiniteTypeQ (TopCat.of (U m)) := finiteTypeQ_U_aux m

/-- `FiniteTypeQ` for `Fin n → U m`, default topology. -/
theorem finiteTypeQ_pi (n m : ℕ) : FiniteTypeQ (TopCat.of (Fin n → U m)) := finiteTypeQ_pi_aux n m

theorem nontrivial_U {m : ℕ} (hm : 1 ≤ m) : Nontrivial (U m) := by
  refine ⟨⟨⟨-1, ?_⟩, 1, ?_⟩⟩
  · rw [Unitary.mem_iff]; simp
  · intro h
    have h1 := congrArg (fun x : U m => (x : Matrix (Fin m) (Fin m) ℂ) ⟨0, hm⟩ ⟨0, hm⟩) h
    simp at h1
    norm_num [Complex.ext_iff] at h1

theorem subsingleton_U0 : Subsingleton (U 0) := inferInstance

noncomputable section Interface
open scoped CDCompact.UInst
namespace UInst
scoped instance instCSDefault (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) := piChartsU n m
end UInst
open scoped UInst
example (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) := inferInstance
example (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) := piChartsU n m
example (n m : ℕ) : NormedAddCommGroup (UPiModel n m) := inferInstance
example (n m : ℕ) : NormedSpace ℝ (UPiModel n m) := inferInstance
example (n m : ℕ) : FiniteDimensional ℝ (UPiModel n m) := inferInstance
example (n m : ℕ) : Module.finrank ℝ (UPiModel n m) = n * m ^ 2 := by
  rw [Module.finrank_pi_fintype]; simp [finrank_ULModel]
end Interface

end CDCompact.GR
