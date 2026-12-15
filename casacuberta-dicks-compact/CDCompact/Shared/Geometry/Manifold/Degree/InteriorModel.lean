/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Geometry.Manifold.Diffeomorph
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary

/-!
# A boundaryless manifold is self-modelled

Let `M` be a manifold modelled on `I : ModelWithCorners ℝ E H` with `BoundarylessManifold I M`
(every point is interior; `I` itself need not be boundaryless), and let `L : E ≃L[ℝ] F`. The type
copy `InteriorModel I L M` carries the charts `c ≫ P` where `P : H → F` is `L ∘ I` restricted to
`I ⁻¹' interior (range I)`. It is a manifold modelled on `𝓘(ℝ, F)`, and the identity is a
diffeomorphism `InteriorModel.diffeomorph : M ≃ₘ^n⟮I, 𝓘(ℝ, F)⟯ InteriorModel I L M`.

This generalizes TauCeti's `BoundarylessModel` (which needs `[I.Boundaryless]`).
-/

open Set Function
open scoped Manifold ContDiff Topology

namespace CDCompact.Degree

noncomputable section

variable {E H F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- `L ∘ I` on the interior of the range of `I`, as an open partial homeomorphism `H → F`. -/
def interiorPH (I : ModelWithCorners ℝ E H) (L : E ≃L[ℝ] F) : OpenPartialHomeomorph H F where
  toFun h := L (I h)
  invFun v := I.symm (L.symm v)
  source := I ⁻¹' interior (range I)
  target := L.symm ⁻¹' interior (range I)
  map_source' h hh := by
    show L.symm (L (I h)) ∈ interior (range I)
    rw [ContinuousLinearEquiv.symm_apply_apply]
    exact hh
  map_target' v hv := by
    show I (I.symm (L.symm v)) ∈ interior (range I)
    rw [I.right_inv (interior_subset hv)]
    exact hv
  left_inv' h _ := by
    show I.symm (L.symm (L (I h))) = h
    rw [ContinuousLinearEquiv.symm_apply_apply, I.left_inv]
  right_inv' v hv := by
    show L (I (I.symm (L.symm v))) = v
    rw [I.right_inv (interior_subset hv), ContinuousLinearEquiv.apply_symm_apply]
  open_source := isOpen_interior.preimage I.continuous
  open_target := isOpen_interior.preimage L.symm.continuous
  continuousOn_toFun := (L.continuous.comp I.continuous).continuousOn
  continuousOn_invFun := (I.continuous_symm.comp L.symm.continuous).continuousOn

section PH

variable (I : ModelWithCorners ℝ E H) (L : E ≃L[ℝ] F)

theorem interiorPH_apply (h : H) : interiorPH I L h = L (I h) := rfl

theorem interiorPH_symm_apply (v : F) : (interiorPH I L).symm v = I.symm (L.symm v) := rfl

theorem interiorPH_source : (interiorPH I L).source = I ⁻¹' interior (range I) := rfl

theorem interiorPH_target : (interiorPH I L).target = L.symm ⁻¹' interior (range I) := rfl

end PH

/-- The type copy of `M` that is modelled on `𝓘(ℝ, F)`. -/
def InteriorModel (_I : ModelWithCorners ℝ E H) (_L : E ≃L[ℝ] F) (M : Type*) := M

namespace InteriorModel

variable (I : ModelWithCorners ℝ E H) (L : E ≃L[ℝ] F) (M : Type*) [TopologicalSpace M]

instance : TopologicalSpace (InteriorModel I L M) := inferInstanceAs (TopologicalSpace M)

instance [T2Space M] : T2Space (InteriorModel I L M) := inferInstanceAs (T2Space M)

instance [CompactSpace M] : CompactSpace (InteriorModel I L M) := inferInstanceAs (CompactSpace M)

instance [ConnectedSpace M] : ConnectedSpace (InteriorModel I L M) :=
  inferInstanceAs (ConnectedSpace M)

/-- The identity homeomorphism to the copy. -/
def toCopy : M ≃ₜ InteriorModel I L M where
  toFun := id
  invFun := id
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_id
  continuous_invFun := continuous_id

@[simp] theorem toCopy_apply (x : M) : toCopy I L M x = x := rfl

@[simp] theorem toCopy_symm_apply (x : InteriorModel I L M) : (toCopy I L M).symm x = x := rfl

variable {M}

/-- The transported chart. -/
def chart (c : OpenPartialHomeomorph M H) : OpenPartialHomeomorph (InteriorModel I L M) F :=
  c.trans (interiorPH I L)

theorem chart_apply (c : OpenPartialHomeomorph M H) (y : InteriorModel I L M) :
    chart I L c y = L (I (c y)) := rfl

theorem chart_symm_apply (c : OpenPartialHomeomorph M H) (v : F) :
    (chart I L c).symm v = c.symm (I.symm (L.symm v)) := rfl

theorem mem_chart_source_iff (c : OpenPartialHomeomorph M H) (y : InteriorModel I L M) :
    y ∈ (chart I L c).source ↔ y ∈ c.source ∧ I (c y) ∈ interior (range I) := Iff.rfl

theorem mem_chart_target_iff (c : OpenPartialHomeomorph M H) (v : F) :
    v ∈ (chart I L c).target ↔
      L.symm v ∈ interior (range I) ∧ I.symm (L.symm v) ∈ c.target := Iff.rfl

variable [ChartedSpace H M] [BoundarylessManifold I M]

instance : ChartedSpace F (InteriorModel I L M) where
  atlas := chart I L '' atlas H M
  chartAt x := chart I L (chartAt H ((toCopy I L M).symm x))
  mem_chart_source x := by
    refine (mem_chart_source_iff I L _ x).2 ⟨mem_chart_source H ((toCopy I L M).symm x), ?_⟩
    have h := (BoundarylessManifold.isInteriorPoint (I := I) (x := ((toCopy I L M).symm x)))
    exact h
  chart_mem_atlas x := mem_image_of_mem _ (chart_mem_atlas H ((toCopy I L M).symm x))

theorem chartAt_eq (x : InteriorModel I L M) :
    chartAt F x = chart I L (chartAt H ((toCopy I L M).symm x)) := rfl

theorem atlas_eq : atlas F (InteriorModel I L M) = chart I L '' atlas H M := rfl

/-- Transition maps of transported charts are smooth on their sources. -/
theorem contDiffOn_chart_trans {n : WithTop ℕ∞} {c d : OpenPartialHomeomorph M H}
    (h : c.symm ≫ₕ d ∈ contDiffGroupoid n I) :
    ContDiffOn ℝ n ((chart I L c).symm ≫ₕ chart I L d)
      ((chart I L c).symm ≫ₕ chart I L d).source := by
  have h1 : ContDiffOn ℝ n (I ∘ (c.symm ≫ₕ d) ∘ I.symm)
      (I.symm ⁻¹' (c.symm ≫ₕ d).source ∩ range I) :=
    (mem_groupoid_of_pregroupoid.1 h).1
  have h2 := (L.contDiff.comp_contDiffOn h1).comp L.symm.contDiff.contDiffOn
    (s := ((chart I L c).symm ≫ₕ chart I L d).source) (by
      intro v hv
      simp only [OpenPartialHomeomorph.trans_source, OpenPartialHomeomorph.symm_source,
        mem_inter_iff, mem_preimage] at hv
      obtain ⟨⟨hv1, hv2⟩, hv3, -⟩ := hv
      refine ⟨?_, interior_subset hv1⟩
      simp only [OpenPartialHomeomorph.trans_source, OpenPartialHomeomorph.symm_source,
        mem_inter_iff, mem_preimage]
      exact ⟨hv2, hv3⟩)
  exact h2.congr fun v _ => rfl

instance {n : WithTop ℕ∞} [IsManifold I n M] : IsManifold 𝓘(ℝ, F) n (InteriorModel I L M) where
  compatible := by
    rintro _ _ ⟨c, hc, rfl⟩ ⟨d, hd, rfl⟩
    have hcd := (contDiffGroupoid n I).compatible hc hd
    have hdc := (contDiffGroupoid n I).compatible hd hc
    refine mem_groupoid_of_pregroupoid.2 ⟨?_, ?_⟩
    · have := contDiffOn_chart_trans I L hcd
      simp only [contDiffPregroupoid, modelWithCornersSelf_coe, modelWithCornersSelf_coe_symm,
        Function.id_comp, Function.comp_id, preimage_id_eq, range_id, inter_univ, id_eq]
      exact this
    · have := contDiffOn_chart_trans I L hdc
      simp only [contDiffPregroupoid, modelWithCornersSelf_coe, modelWithCornersSelf_coe_symm,
        Function.id_comp, Function.comp_id, preimage_id_eq, range_id, inter_univ, id_eq,
        OpenPartialHomeomorph.trans_symm_eq_symm_trans_symm, OpenPartialHomeomorph.symm_symm]
      rw [← OpenPartialHomeomorph.symm_source, OpenPartialHomeomorph.trans_symm_eq_symm_trans_symm,
        OpenPartialHomeomorph.symm_symm]
      exact this

/-- The identity, as a diffeomorphism from `M` to its self-modelled copy. -/
def diffeomorph (n : WithTop ℕ∞) [IsManifold I n M] :
    Diffeomorph I 𝓘(ℝ, F) M (InteriorModel I L M) n where
  toEquiv := (toCopy I L M).toEquiv
  contMDiff_toFun := by
    change ContMDiff I 𝓘(ℝ, F) n (toCopy I L M)
    intro x
    have h := (contMDiff_id : ContMDiff I I n (id : M → M)) x
    rw [contMDiffAt_iff] at h ⊢
    refine ⟨(toCopy I L M).continuous.continuousAt, ?_⟩
    have hcoord : writtenInExtChartAt I 𝓘(ℝ, F) x (toCopy I L M) =
        L ∘ writtenInExtChartAt I I x id := rfl
    change ContDiffWithinAt ℝ n (writtenInExtChartAt I 𝓘(ℝ, F) x (toCopy I L M)) _ _
    rw [hcoord]
    exact L.contDiff.contDiffAt.comp_contDiffWithinAt _ h.2
  contMDiff_invFun := by
    change ContMDiff 𝓘(ℝ, F) I n (toCopy I L M).symm
    intro y
    obtain ⟨x, rfl⟩ := (toCopy I L M).surjective y
    have h := (contMDiff_id : ContMDiff I I n (id : M → M)) x
    rw [contMDiffAt_iff] at h ⊢
    refine ⟨(toCopy I L M).symm.continuous.continuousAt, ?_⟩
    have hcoord : writtenInExtChartAt 𝓘(ℝ, F) I (toCopy I L M x) (toCopy I L M).symm =
        writtenInExtChartAt I I x id ∘ L.symm := rfl
    change ContDiffWithinAt ℝ n
      (writtenInExtChartAt 𝓘(ℝ, F) I (toCopy I L M x) (toCopy I L M).symm) _ _
    rw [hcoord]
    have hint : extChartAt I x x ∈ interior (range I) :=
      BoundarylessManifold.isInteriorPoint (I := I) (x := x)
    have hw : ContDiffAt ℝ n (writtenInExtChartAt I I x id) (extChartAt I x x) :=
      h.2.contDiffAt (mem_interior_iff_mem_nhds.1 hint)
    have hpt : extChartAt 𝓘(ℝ, F) (toCopy I L M x) (toCopy I L M x) =
        L (extChartAt I x x) := rfl
    rw [hpt]
    have hw' : ContDiffAt ℝ n (writtenInExtChartAt I I x id)
        (L.symm (L (extChartAt I x x))) := by
      rw [ContinuousLinearEquiv.symm_apply_apply]; exact hw
    exact (hw'.comp _ L.symm.contDiff.contDiffAt).contDiffWithinAt

@[simp] theorem coe_diffeomorph (n : WithTop ℕ∞) [IsManifold I n M] :
    ⇑(diffeomorph I L (M := M) n) = toCopy I L M := rfl

@[simp] theorem coe_diffeomorph_symm (n : WithTop ℕ∞) [IsManifold I n M] :
    ⇑(diffeomorph I L (M := M) n).symm = (toCopy I L M).symm := rfl

end InteriorModel

end

end CDCompact.Degree
