/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Quotient.Tube
import TauCeti.Geometry.Manifold.Instances.Quotient
import TauCeti.Geometry.Manifold.Instances.Sigma
import TauCeti.Geometry.Manifold.ContMDiff.Sigma

/-!
# Quotient manifold theorem: the smooth structure on `M ⧸ K`

Let `K` act smoothly, freely and properly on `M`. For every `x : M` fix a
linear slice `sliceLin x` and a tube radius `tubeRadius x`, and let
`B x = ball 0 (tubeRadius x) ⊆ Q`.

* `SliceSpace = Σ x : M, B x`, a manifold modelled on `Q` (TauCeti `ChartedSpace.sigma`).
* `sliceProj : SliceSpace → M ⧸ K`, `⟨x, w⟩ ↦ π (slice x w)`, is a local homeomorphism
  (`isLocalHomeomorph_sliceProj`, from `IsTubeRadius.isOpenEmbedding`) with right inverse
  `q ↦ ⟨q.out, 0⟩`, and it has smooth local deck transformations (`sliceProj_deck`, built from the
  local inverses of the slice maps).
* `chartedSpace`, `isManifold`: the charts pushed forward along `sliceProj` (TauCeti
  `IsLocalHomeomorph.chartedSpaceOfRightInverse`), and they form a smooth atlas; for them
  `sliceProj` is a local diffeomorphism (`isLocalDiffeomorph_sliceProj`).
-/

open Function Set Filter Manifold Topology
open scoped ContDiff Manifold

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.QMT

noncomputable section

variable {EK : Type} [NormedAddCommGroup EK] [NormedSpace ℝ EK] [FiniteDimensional ℝ EK]
  {HK : Type} [TopologicalSpace HK] (IK : ModelWithCorners ℝ EK HK)
  {EM : Type} [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
  {HM : Type} [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [IM.Boundaryless]
  {K : Type} [Group K] [TopologicalSpace K] [ChartedSpace HK K] [LieGroup IK ∞ K]
  [BoundarylessManifold IK K]
  {M : Type} [TopologicalSpace M] [T2Space M] [ChartedSpace HM M] [IsManifold IM ∞ M]
  [MulAction K M] [ContMDiffSMul IK IM ∞ K M] [ProperSMul K M]
  (hfree : ∀ (k : K) (x : M), k • x = x → k = 1)

/-- The projection to the orbit space. -/
local notation "πK" => Quotient.mk (MulAction.orbitRel K M)

/-- A chosen linear slice at each point (`exists_sliceLin`). -/
def sliceLin (x : M) : QuotientModel EK EM →L[ℝ] EM :=
  (exists_sliceLin IK IM (fun k => hfree k x)).choose

omit [BoundarylessManifold IK K] [ProperSMul K M] in
theorem sliceLin_spec (x : M) :
    Injective (sliceLin IK IM hfree x) ∧
      IsCompl ((TauCeti.InfinitesimalAction.fundamental IK K IM M).orbitTangent x :
        Submodule ℝ EM) (LinearMap.range (sliceLin IK IM hfree x).toLinearMap) :=
  (exists_sliceLin IK IM (fun k => hfree k x)).choose_spec

/-- A chosen tube radius at each point (`exists_isTubeRadius`). -/
def tubeRadius (x : M) : ℝ :=
  (exists_isTubeRadius (IK := IK) (IM := IM) (fun k => hfree k x) (sliceLin_spec IK IM hfree x).1
    (sliceLin_spec IK IM hfree x).2).choose

theorem isTubeRadius_tubeRadius (x : M) :
    IsTubeRadius IK IM K x (sliceLin IK IM hfree x) (tubeRadius IK IM hfree x) :=
  (exists_isTubeRadius (IK := IK) (IM := IM) (fun k => hfree k x) (sliceLin_spec IK IM hfree x).1
    (sliceLin_spec IK IM hfree x).2).choose_spec

include IK IM hfree in
/-- The disjoint union of the slice balls: `Σ x : M, ball 0 (tubeRadius x)`, a manifold modelled
on `Q = QuotientModel EK EM`. -/
abbrev SliceSpace : Type :=
  Σ x : M, tubeBall EK EM (tubeRadius IK IM hfree x)

/-- The projection `⟨x, w⟩ ↦ π (slice x w)` from the slices to the orbit space. -/
def sliceProj (z : SliceSpace IK IM hfree) : MulAction.orbitRel.Quotient K M :=
  πK (slice IM z.1 (sliceLin IK IM hfree z.1) (z.2 : QuotientModel EK EM))

/-- The section `q ↦ ⟨q.out, 0⟩` of `sliceProj`. -/
def sliceSection (q : MulAction.orbitRel.Quotient K M) : SliceSpace IK IM hfree :=
  ⟨Quotient.out q, ⟨0, Metric.mem_ball_self (isTubeRadius_tubeRadius IK IM hfree _).pos⟩⟩

theorem sliceProj_rightInverse :
    RightInverse (sliceSection IK IM hfree) (sliceProj IK IM hfree) := by
  intro q
  change πK (slice IM (Quotient.out q) (sliceLin IK IM hfree (Quotient.out q)) 0) = q
  rw [slice_zero]
  exact Quotient.out_eq q

/-- `sliceProj` is a local homeomorphism: on each component it is the open embedding
`IsTubeRadius.isOpenEmbedding`. -/
theorem isLocalHomeomorph_sliceProj : IsLocalHomeomorph (sliceProj IK IM hfree) := by
  rw [isLocalHomeomorph_iff_isOpenEmbedding_restrict]
  rintro ⟨x, a⟩
  have hemb := IsOpenEmbedding.sigmaMk
    (σ := fun x : M => (tubeBall EK EM (tubeRadius IK IM hfree x) : Type)) (i := x)
  refine ⟨range (Sigma.mk x), hemb.isOpen_range.mem_nhds ⟨a, rfl⟩, ?_⟩
  set e := hemb.isEmbedding.toHomeomorph with he
  have hg := (isTubeRadius_tubeRadius IK IM hfree x).isOpenEmbedding
  have hfun : (range (Sigma.mk x)).domRestrict (sliceProj IK IM hfree) =
      (fun w : tubeBall EK EM (tubeRadius IK IM hfree x) =>
        πK (slice IM x (sliceLin IK IM hfree x) (w : QuotientModel EK EM))) ∘ e.symm := by
    funext p
    obtain ⟨_, c, rfl⟩ := p
    have hc : e.symm ⟨Sigma.mk x c, ⟨c, rfl⟩⟩ = c := e.symm_apply_apply c
    simp only [Function.comp_apply, hc]
    rfl
  rw [hfun]
  exact hg.comp e.symm.isOpenEmbedding

/-- **Smooth local deck transformations** of `sliceProj`: if `⟨x, a⟩` and `⟨y, b⟩` lie over the
same orbit, then near `⟨x, a⟩` the map `⟨x, w⟩ ↦ ⟨y, pr₂ (ℓ (slice x w))⟩`, with `ℓ` a local
inverse of the slice map of `y` at `(g, b)`, is smooth, sends `⟨x, a⟩` to `⟨y, b⟩` and commutes
with `sliceProj`. -/
theorem sliceProj_deck : ∀ z w : SliceSpace IK IM hfree,
    sliceProj IK IM hfree z = sliceProj IK IM hfree w →
    ∃ φ : SliceSpace IK IM hfree → SliceSpace IK IM hfree,
      ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞ φ z ∧ φ z = w ∧
        sliceProj IK IM hfree ∘ φ =ᶠ[𝓝 z] sliceProj IK IM hfree := by
  classical
  rintro ⟨x, a⟩ ⟨y, b⟩ hab
  have hab' : πK (slice IM x (sliceLin IK IM hfree x) (a : QuotientModel EK EM)) =
      πK (slice IM y (sliceLin IK IM hfree y) (b : QuotientModel EK EM)) := hab
  set Lx := sliceLin IK IM hfree x with hLx
  set Ly := sliceLin IK IM hfree y with hLy
  have htx := isTubeRadius_tubeRadius IK IM hfree x
  have hty := isTubeRadius_tubeRadius IK IM hfree y
  obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.1 (MulAction.orbitRel_apply.1 (Quotient.exact hab'))
  have hD := hty.isLocalDiffeomorphAt (b : QuotientModel EK EM) b.2 g
  set ℓ := hD.localInverse with hℓ
  have hgx : sliceMap IM (K := K) y Ly (g, (b : QuotientModel EK EM)) =
      slice IM x Lx (a : QuotientModel EK EM) := hg
  have hsrc : slice IM x Lx (a : QuotientModel EK EM) ∈ ℓ.source := by
    rw [← hgx]
    exact hD.localInverse_mem_source
  have hℓa : ℓ (slice IM x Lx (a : QuotientModel EK EM)) = (g, (b : QuotientModel EK EM)) := by
    rw [← hgx]
    exact hD.localInverse_left_inv hD.localInverse_mem_target
  have hℓsm : ContMDiffAt IM (IK.prod 𝓘(ℝ, QuotientModel EK EM)) ∞ ℓ
      (slice IM x Lx (a : QuotientModel EK EM)) := by
    rw [← hgx]
    exact hD.contMDiffAt_localInverse
  have hσx : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IM ∞ (slice IM x Lx)
      (a : QuotientModel EK EM) :=
    htx.contMDiffOn_slice.contMDiffAt (Metric.isOpen_ball.mem_nhds a.2)
  set ψ : QuotientModel EK EM → QuotientModel EK EM := fun w => (ℓ (slice IM x Lx w)).2 with hψdef
  have hψ : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞ ψ
      (a : QuotientModel EK EM) :=
    contMDiffAt_snd.comp (a : QuotientModel EK EM) (hℓsm.comp (a : QuotientModel EK EM) hσx)
  have hψa : ψ a = b := by
    change (ℓ (slice IM x Lx (a : QuotientModel EK EM))).2 = b
    rw [hℓa]
  have hbB : ψ a ∈ tubeBall EK EM (tubeRadius IK IM hfree y) := by
    rw [hψa]
    exact b.2
  have hev : ∀ᶠ w in 𝓝 (a : QuotientModel EK EM), slice IM x Lx w ∈ ℓ.source ∧
      ψ w ∈ tubeBall EK EM (tubeRadius IK IM hfree y) :=
    Filter.Eventually.and (hσx.continuousAt.preimage_mem_nhds (ℓ.open_source.mem_nhds hsrc))
      (hψ.continuousAt.preimage_mem_nhds
        ((tubeBall EK EM (tubeRadius IK IM hfree y)).isOpen.mem_nhds hbB))
  have hevS : ∀ᶠ w : tubeBall EK EM (tubeRadius IK IM hfree x) in 𝓝 a,
      slice IM x Lx (w : QuotientModel EK EM) ∈ ℓ.source ∧
      ψ (w : QuotientModel EK EM) ∈ tubeBall EK EM (tubeRadius IK IM hfree y) :=
    (continuous_subtype_val.tendsto a).eventually hev
  refine ⟨fun z => if h : z.1 = x ∧
      ψ (z.2 : QuotientModel EK EM) ∈ tubeBall EK EM (tubeRadius IK IM hfree y) then
      ⟨y, ⟨ψ (z.2 : QuotientModel EK EM), h.2⟩⟩ else z, ?_, ?_, ?_⟩
  · rw [TauCeti.contMDiffAt_sigma_iff]
    let ψ' : tubeBall EK EM (tubeRadius IK IM hfree x) →
        tubeBall EK EM (tubeRadius IK IM hfree y) := fun w =>
      if h : ψ (w : QuotientModel EK EM) ∈ tubeBall EK EM (tubeRadius IK IM hfree y) then
        ⟨ψ w, h⟩ else b
    have hψ'val : ∀ w : tubeBall EK EM (tubeRadius IK IM hfree x),
        ψ (w : QuotientModel EK EM) ∈ tubeBall EK EM (tubeRadius IK IM hfree y) →
        ((ψ' w : tubeBall EK EM (tubeRadius IK IM hfree y)) : QuotientModel EK EM) = ψ w := by
      intro w hw
      change ((if h : ψ (w : QuotientModel EK EM) ∈ tubeBall EK EM (tubeRadius IK IM hfree y) then
        ⟨ψ w, h⟩ else b : tubeBall EK EM (tubeRadius IK IM hfree y)) : QuotientModel EK EM) = ψ w
      split_ifs
      rfl
    have hψ' : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞ ψ' a := by
      rw [← ContMDiffAt.subtypeVal_comp_iff]
      have h1 : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
          (fun w : tubeBall EK EM (tubeRadius IK IM hfree x) => ψ w) a :=
        contMDiffAt_subtype_iff.2 hψ
      refine h1.congr_of_eventuallyEq ?_
      filter_upwards [hevS] with w hw
      exact hψ'val w hw.2
    have hmk := (TauCeti.contMDiffAt_sigmaMk_iff
      (M := fun x : M => (tubeBall EK EM (tubeRadius IK IM hfree x) : Type)) (i := y)).2 hψ'
    refine hmk.congr_of_eventuallyEq ?_
    filter_upwards [hevS] with w hw
    simp only [Function.comp_apply]
    split_ifs with hc
    · exact congrArg (Sigma.mk y) (Subtype.ext (hψ'val w hw.2).symm)
    · exact (hc ⟨by simp, hw.2⟩).elim
  · beta_reduce
    split_ifs with hc
    · exact congrArg (Sigma.mk y) (Subtype.ext hψa)
    · exact absurd ⟨rfl, hbB⟩ hc
  · rw [← (IsOpenEmbedding.sigmaMk
      (σ := fun x : M => (tubeBall EK EM (tubeRadius IK IM hfree x) : Type)) (i := x)).map_nhds_eq a,
      Filter.EventuallyEq, Filter.eventually_map]
    filter_upwards [hevS] with w hw
    simp only [Function.comp_apply]
    split_ifs with hc
    · change πK (slice IM y Ly (ψ (w : QuotientModel EK EM))) =
        πK (slice IM x Lx (w : QuotientModel EK EM))
      have hr := hD.localInverse_right_inv hw.1
      change (ℓ (slice IM x Lx (w : QuotientModel EK EM))).1 •
        slice IM y Ly (ψ (w : QuotientModel EK EM)) = slice IM x Lx (w : QuotientModel EK EM) at hr
      apply Quotient.sound
      change slice IM y Ly (ψ (w : QuotientModel EK EM)) ∈
        MulAction.orbit K (slice IM x Lx (w : QuotientModel EK EM))
      exact ⟨(ℓ (slice IM x Lx (w : QuotientModel EK EM))).1⁻¹, inv_smul_eq_iff.2 hr.symm⟩
    · exact (hc ⟨by simp, hw.2⟩).elim


/-- **The charts of the orbit space**: pushed forward from the slices along the
local homeomorphism `sliceProj`. -/
@[instance_reducible]
def chartedSpace : ChartedSpace (QuotientModel EK EM) (MulAction.orbitRel.Quotient K M) :=
  (isLocalHomeomorph_sliceProj IK IM hfree).chartedSpaceOfRightInverse
    (sliceProj_rightInverse IK IM hfree)

/-- **The charts of the orbit space form a smooth atlas.** -/
theorem isManifold :
    letI := chartedSpace IK IM hfree
    IsManifold 𝓘(ℝ, QuotientModel EK EM) ∞ (MulAction.orbitRel.Quotient K M) :=
  (isLocalHomeomorph_sliceProj IK IM hfree).isManifold_chartedSpaceOfRightInverse
    (sliceProj_rightInverse IK IM hfree) (sliceProj_deck IK IM hfree)

/-- **`sliceProj` is a smooth local diffeomorphism** for the charts of `chartedSpace`. -/
theorem isLocalDiffeomorph_sliceProj :
    letI := chartedSpace IK IM hfree
    IsLocalDiffeomorph 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree) :=
  (isLocalHomeomorph_sliceProj IK IM hfree).isLocalDiffeomorph_chartedSpaceOfRightInverse
    (sliceProj_rightInverse IK IM hfree) (sliceProj_deck IK IM hfree)

/-- **`sliceProj` is smooth** for the charts of `chartedSpace`. -/
theorem contMDiff_sliceProj :
    letI := chartedSpace IK IM hfree
    ContMDiff 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞ (sliceProj IK IM hfree) :=
  (isLocalHomeomorph_sliceProj IK IM hfree).contMDiff_chartedSpaceOfRightInverse
    (sliceProj_rightInverse IK IM hfree) (sliceProj_deck IK IM hfree)

end

end CDCompact.QMT
