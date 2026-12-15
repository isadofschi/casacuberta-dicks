/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Geometry.Manifold.ContMDiff.Constructions

/-!
# The derivative of a coordinate of a product manifold
-/

open scoped Manifold ContDiff
open Set

namespace CDCompact

variable {ι : Type} [Fintype ι] {Ei : ι → Type} [∀ i, NormedAddCommGroup (Ei i)]
  [∀ i, NormedSpace ℝ (Ei i)] {Hi : ι → Type} [∀ i, TopologicalSpace (Hi i)]
  {Ii : ∀ i, ModelWithCorners ℝ (Ei i) (Hi i)} {Mi : ι → Type} [∀ i, TopologicalSpace (Mi i)]
  [∀ i, ChartedSpace (Hi i) (Mi i)]

theorem mfderiv_apply_pi (j : ι) (y : ∀ i, Mi i) (w : ∀ i, Ei i) :
    mfderiv (ModelWithCorners.pi Ii) (Ii j) (fun x : ∀ i, Mi i => x j) y w = w j := by
  have h := mdifferentiableAt_apply (Ii := Ii) (i := j) (x := y)
  rw [h.mfderiv]
  have hev : (writtenInExtChartAt (ModelWithCorners.pi Ii) (Ii j) y (fun x : ∀ i, Mi i => x j))
      =ᶠ[nhdsWithin ((extChartAt (ModelWithCorners.pi Ii) y) y) (range (ModelWithCorners.pi Ii))]
      (fun u : ∀ i, Ei i => u j) := by
    filter_upwards [extChartAt_target_mem_nhdsWithin (I := ModelWithCorners.pi Ii) y] with u hu
    simp only [extChartAt, OpenPartialHomeomorph.extend, piChartedSpace_chartAt,
      OpenPartialHomeomorph.pi_toPartialHomeomorph, PartialEquiv.coe_trans_symm,
      ModelWithCorners.toPartialEquiv_coe, ModelWithCorners.toPartialEquiv_coe_symm,
      PartialEquiv.trans_target, ModelWithCorners.target_eq, PartialEquiv.pi_target,
      mem_inter_iff, mem_range, mem_preimage, writtenInExtChartAt, Function.comp] at hu ⊢
    have hz := hu.2 j (mem_univ j)
    obtain ⟨z, hzu⟩ := hu.1
    subst hzu
    change Ii j ((chartAt (Hi j) (y j)) ((chartAt (Hi j) (y j)).symm
      ((ModelWithCorners.pi Ii).symm ((ModelWithCorners.pi Ii) z) j))) = _
    rw [(chartAt (Hi j) (y j)).right_inv hz]
    show Ii j ((Ii j).symm (Ii j (z j))) = Ii j (z j)
    rw [(Ii j).left_inv]
  have hx : (extChartAt (ModelWithCorners.pi Ii) y) y ∈ range (ModelWithCorners.pi Ii) :=
    extChartAt_target_subset_range y (mem_extChartAt_target y)
  rw [hev.fderivWithin_eq (hev.eq_of_nhdsWithin hx)]
  have hp : fderivWithin ℝ (fun u : ∀ i, Ei i => u j) (range (ModelWithCorners.pi Ii))
      ((extChartAt (ModelWithCorners.pi Ii) y) y) = ContinuousLinearMap.proj (R := ℝ) (φ := Ei) j :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := Ei) j).fderivWithin ((ModelWithCorners.pi Ii).uniqueDiffOn _ hx)
  rw [hp]
  rfl



variable {EM : Type} [NormedAddCommGroup EM] [NormedSpace ℝ EM] {HM : Type}
  [TopologicalSpace HM] {J : ModelWithCorners ℝ EM HM} {M : Type} [TopologicalSpace M]
  [ChartedSpace HM M] {F : M → ∀ i, Mi i} {p : M}

/-- The `j`-th component of the differential of a map into a product manifold. -/
theorem mfderiv_pi_component (hF : MDifferentiableAt J (ModelWithCorners.pi Ii) F p) (j : ι)
    (v : EM) :
    mfderiv J (ModelWithCorners.pi Ii) F p v j = mfderiv J (Ii j) (fun z => F z j) p v := by
  have h := mfderiv_comp p (mdifferentiableAt_apply (Ii := Ii) (i := j) (x := F p)) hF
  have h2 : mfderiv J (Ii j) (fun z => F z j) p v =
      mfderiv (ModelWithCorners.pi Ii) (Ii j) (fun x : ∀ i, Mi i => x j) (F p)
        (mfderiv J (ModelWithCorners.pi Ii) F p v) := by
    have := congrArg (fun L => L v) h
    exact this
  rw [h2]
  exact (mfderiv_apply_pi j (F p) _).symm

end CDCompact
