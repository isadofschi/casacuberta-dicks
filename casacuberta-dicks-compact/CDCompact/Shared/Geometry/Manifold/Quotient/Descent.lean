/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Quotient.Charts
import TauCeti.Geometry.Manifold.Submersion.Split

/-!
# Quotient manifold theorem: the projection, descent, submersion

With the charts `CDCompact.QMT.chartedSpace` on `M ⧸ K`:

* `sliceIncl x : Q → SliceSpace` includes `Q` into the component of `x` (junk outside the ball);
  on the ball it is a local diffeomorphism (`isLocalDiffeomorphAt_sliceIncl`).
* `exists_lift`: near every `m : M`, `π = sliceProj ∘ sliceIncl m ∘ χ` with `χ` smooth.
* `contMDiff_mk`: the projection `π : M → M ⧸ K` is smooth.
* `contMDiff_of_comp_mk`: a map out of `M ⧸ K` whose composite with `π` is smooth is smooth
  (no `IsManifold` on the target is needed).
* `surjective_mfderiv_mk`, `isSubmersion_mk`: `π` is a submersion.
* `nonempty_quotientManifoldData`: the full `QuotientManifoldData` for a free proper action.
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

open Classical in
/-- `w ↦ w` into the ball `tubeBall (tubeRadius x)`, sending points outside the ball to `0`. -/
def ballRestrict (x : M) (w : QuotientModel EK EM) : tubeBall EK EM (tubeRadius IK IM hfree x) :=
  if h : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x) then ⟨w, h⟩
  else ⟨0, Metric.mem_ball_self (isTubeRadius_tubeRadius IK IM hfree x).pos⟩

theorem ballRestrict_of_mem {x : M} {w : QuotientModel EK EM}
    (hw : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x)) :
    ballRestrict IK IM hfree x w = ⟨w, hw⟩ := by
  unfold ballRestrict
  split_ifs
  rfl

theorem contMDiffAt_ballRestrict {x : M} {w : QuotientModel EK EM}
    (hw : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x)) :
    ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (ballRestrict IK IM hfree x) w := by
  rw [← ContMDiffAt.subtypeVal_comp_iff]
  refine contMDiffAt_id.congr_of_eventuallyEq ?_
  filter_upwards [(tubeBall EK EM (tubeRadius IK IM hfree x)).isOpen.mem_nhds hw] with v hv
  change ((ballRestrict IK IM hfree x v : tubeBall EK EM (tubeRadius IK IM hfree x)) :
    QuotientModel EK EM) = v
  rw [ballRestrict_of_mem IK IM hfree hv]

/-- The inclusion of `Q` into the component of `x` of `SliceSpace` (junk outside the ball). -/
def sliceIncl (x : M) (w : QuotientModel EK EM) : SliceSpace IK IM hfree :=
  ⟨x, ballRestrict IK IM hfree x w⟩

theorem sliceIncl_of_mem {x : M} {w : QuotientModel EK EM}
    (hw : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x)) :
    sliceIncl IK IM hfree x w = ⟨x, ⟨w, hw⟩⟩ := by
  unfold sliceIncl
  rw [ballRestrict_of_mem IK IM hfree hw]

theorem sliceProj_sliceIncl {x : M} {w : QuotientModel EK EM}
    (hw : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x)) :
    sliceProj IK IM hfree (sliceIncl IK IM hfree x w) = πK (slice IM x (sliceLin IK IM hfree x) w) := by
  rw [sliceIncl_of_mem IK IM hfree hw]
  rfl

theorem contMDiffAt_sliceIncl {x : M} {w : QuotientModel EK EM}
    (hw : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x)) :
    ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceIncl IK IM hfree x) w :=
  (TauCeti.contMDiffAt_sigmaMk_iff
    (M := fun x : M => (tubeBall EK EM (tubeRadius IK IM hfree x) : Type)) (i := x)).2
    (contMDiffAt_ballRestrict IK IM hfree hw)

/-- `sliceIncl x` as a partial diffeomorphism from the ball onto the component of `x`. -/
def sliceInclPD (x : M) :
    PartialDiffeomorph 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM)
      (QuotientModel EK EM) (SliceSpace IK IM hfree) ∞ where
  toFun := sliceIncl IK IM hfree x
  invFun z := (z.2 : QuotientModel EK EM)
  source := (tubeBall EK EM (tubeRadius IK IM hfree x) : Set (QuotientModel EK EM))
  target := range (Sigma.mk x)
  map_source' w hw := by
    rw [sliceIncl_of_mem IK IM hfree hw]
    exact ⟨_, rfl⟩
  map_target' := by
    rintro _ ⟨c, rfl⟩
    exact c.2
  left_inv' w hw := by
    rw [sliceIncl_of_mem IK IM hfree hw]
  right_inv' := by
    rintro _ ⟨c, rfl⟩
    exact sliceIncl_of_mem IK IM hfree c.2
  open_source := (tubeBall EK EM (tubeRadius IK IM hfree x)).isOpen
  open_target := (IsOpenEmbedding.sigmaMk
    (σ := fun x : M => (tubeBall EK EM (tubeRadius IK IM hfree x) : Type)) (i := x)).isOpen_range
  contMDiffOn_toFun w hw := (contMDiffAt_sliceIncl IK IM hfree hw).contMDiffWithinAt
  contMDiffOn_invFun := by
    rintro _ ⟨c, rfl⟩
    refine ContMDiffAt.contMDiffWithinAt ?_
    rw [TauCeti.contMDiffAt_sigma_iff]
    exact (contMDiff_subtype_val (U := tubeBall EK EM (tubeRadius IK IM hfree x))).contMDiffAt

theorem isLocalDiffeomorphAt_sliceIncl {x : M} {w : QuotientModel EK EM}
    (hw : w ∈ tubeBall EK EM (tubeRadius IK IM hfree x)) :
    IsLocalDiffeomorphAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceIncl IK IM hfree x) w :=
  ⟨sliceInclPD IK IM hfree x, hw, fun _ _ => rfl⟩

/-- **Local lifts of the projection.** Near every `m : M`, `π = sliceProj ∘ sliceIncl m ∘ χ` for a
map `χ : M → Q` smooth at `m` with `χ m = 0` (`χ` is the slice coordinate of a local inverse of the
slice map at `(1, 0)`). -/
theorem exists_lift (m : M) :
    ∃ χ : M → QuotientModel EK EM, ContMDiffAt IM 𝓘(ℝ, QuotientModel EK EM) ∞ χ m ∧ χ m = 0 ∧
      ∀ᶠ m' in 𝓝 m, χ m' ∈ tubeBall EK EM (tubeRadius IK IM hfree m) ∧
        πK m' = sliceProj IK IM hfree (sliceIncl IK IM hfree m (χ m')) := by
  set L := sliceLin IK IM hfree m with hL
  have ht := isTubeRadius_tubeRadius IK IM hfree m
  have h0 : (0 : QuotientModel EK EM) ∈ Metric.ball (0 : QuotientModel EK EM)
      (tubeRadius IK IM hfree m) := Metric.mem_ball_self ht.pos
  have hD := ht.isLocalDiffeomorphAt 0 h0 1
  set ℓ := hD.localInverse with hℓ
  have hm : sliceMap IM (K := K) m L (1, 0) = m := by
    change (1 : K) • slice IM m L 0 = m
    rw [one_smul, slice_zero]
  have hsrc : m ∈ ℓ.source := by
    rw [← hm]
    exact hD.localInverse_mem_source
  have hℓm : ℓ m = (1, 0) := by
    rw [← hm]
    exact hD.localInverse_left_inv hD.localInverse_mem_target
  have hℓsm : ContMDiffAt IM (IK.prod 𝓘(ℝ, QuotientModel EK EM)) ∞ ℓ m := by
    rw [← hm]
    exact hD.contMDiffAt_localInverse
  refine ⟨fun m' => (ℓ m').2, contMDiffAt_snd.comp m hℓsm, by simp only [hℓm], ?_⟩
  have hχc : ContinuousAt (fun m' => (ℓ m').2) m := (contMDiffAt_snd.comp m hℓsm).continuousAt
  have hχm : (fun m' => (ℓ m').2) m ∈ tubeBall EK EM (tubeRadius IK IM hfree m) := by
    simp only [hℓm]
    exact h0
  filter_upwards [ℓ.open_source.mem_nhds hsrc,
    hχc.preimage_mem_nhds ((tubeBall EK EM (tubeRadius IK IM hfree m)).isOpen.mem_nhds hχm)]
    with m' hm' hχ
  refine ⟨hχ, ?_⟩
  rw [sliceProj_sliceIncl IK IM hfree hχ]
  have hr := hD.localInverse_right_inv hm'
  change (ℓ m').1 • slice IM m L (ℓ m').2 = m' at hr
  apply Quotient.sound
  change m' ∈ MulAction.orbit K (slice IM m L (ℓ m').2)
  exact ⟨(ℓ m').1, hr⟩

/-- **The projection `π : M → M ⧸ K` is smooth.** -/
theorem contMDiff_mk :
    letI := chartedSpace IK IM hfree
    ContMDiff IM 𝓘(ℝ, QuotientModel EK EM) ∞ (Quotient.mk (MulAction.orbitRel K M)) := by
  let := chartedSpace IK IM hfree
  have hP : ContMDiff 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree) := contMDiff_sliceProj IK IM hfree
  refine fun m => ?_
  obtain ⟨χ, hχ, hχ0, hev⟩ := exists_lift IK IM hfree m
  have hin : χ m ∈ tubeBall EK EM (tubeRadius IK IM hfree m) := by
    rw [hχ0]
    exact Metric.mem_ball_self (isTubeRadius_tubeRadius IK IM hfree m).pos
  have h1 : ContMDiffAt IM 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree ∘ sliceIncl IK IM hfree m ∘ χ) m :=
    (hP _).comp m ((contMDiffAt_sliceIncl IK IM hfree hin).comp m hχ)
  exact h1.congr_of_eventuallyEq (hev.mono fun _ h => h.2)

/-- **Descent of smoothness.** A map out of `M ⧸ K` whose composite with the projection is smooth
is smooth. No `IsManifold` structure on the target is needed. -/
theorem contMDiff_of_comp_mk {EN HN N : Type} [NormedAddCommGroup EN] [NormedSpace ℝ EN]
    [TopologicalSpace HN] (IN : ModelWithCorners ℝ EN HN) [TopologicalSpace N] [ChartedSpace HN N]
    (f : MulAction.orbitRel.Quotient K M → N)
    (hf : ContMDiff IM IN ∞ (f ∘ Quotient.mk (MulAction.orbitRel K M))) :
    letI := chartedSpace IK IM hfree
    ContMDiff 𝓘(ℝ, QuotientModel EK EM) IN ∞ f := by
  let := chartedSpace IK IM hfree
  have hLD : IsLocalDiffeomorph 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree) := isLocalDiffeomorph_sliceProj IK IM hfree
  have hfS : ContMDiff 𝓘(ℝ, QuotientModel EK EM) IN ∞ (f ∘ sliceProj IK IM hfree) := by
    rw [TauCeti.contMDiff_sigma_iff]
    intro x c
    have hσ : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IM ∞
        (slice IM x (sliceLin IK IM hfree x)) (c : QuotientModel EK EM) :=
      (isTubeRadius_tubeRadius IK IM hfree x).contMDiffOn_slice.contMDiffAt
        (Metric.isOpen_ball.mem_nhds c.2)
    have hσ' : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IM ∞
        (fun c : tubeBall EK EM (tubeRadius IK IM hfree x) =>
          slice IM x (sliceLin IK IM hfree x) (c : QuotientModel EK EM)) c :=
      contMDiffAt_subtype_iff.2 hσ
    exact (hf _).comp c hσ'
  refine fun q => ?_
  have hq : sliceProj IK IM hfree (sliceSection IK IM hfree q) = q :=
    sliceProj_rightInverse IK IM hfree q
  have hD := hLD (sliceSection IK IM hfree q)
  have h2 : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IN ∞
      ((f ∘ sliceProj IK IM hfree) ∘ hD.localInverse)
      (sliceProj IK IM hfree (sliceSection IK IM hfree q)) :=
    (hfS _).comp _ hD.contMDiffAt_localInverse
  have hev := hD.localInverse_eventuallyEq_right.fun_comp f
  have h3 : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IN ∞ f
      (sliceProj IK IM hfree (sliceSection IK IM hfree q)) :=
    h2.congr_of_eventuallyEq hev.symm
  rwa [hq] at h3

/-- **Smooth maps out of the orbit space** are those whose composite with the projection is
smooth. -/
theorem contMDiff_iff_comp_mk {EN HN N : Type} [NormedAddCommGroup EN] [NormedSpace ℝ EN]
    [TopologicalSpace HN] (IN : ModelWithCorners ℝ EN HN) [TopologicalSpace N] [ChartedSpace HN N]
    (f : MulAction.orbitRel.Quotient K M → N) :
    letI := chartedSpace IK IM hfree
    ContMDiff 𝓘(ℝ, QuotientModel EK EM) IN ∞ f ↔
      ContMDiff IM IN ∞ (f ∘ Quotient.mk (MulAction.orbitRel K M)) := by
  let := chartedSpace IK IM hfree
  exact ⟨fun h => h.comp (contMDiff_mk IK IM hfree), contMDiff_of_comp_mk IK IM hfree IN f⟩

/-- **The differential of the projection is surjective** at every point. -/
theorem surjective_mfderiv_mk (m : M) :
    letI := chartedSpace IK IM hfree
    Surjective (mfderiv IM 𝓘(ℝ, QuotientModel EK EM) (Quotient.mk (MulAction.orbitRel K M)) m) := by
  let := chartedSpace IK IM hfree
  have : IsManifold 𝓘(ℝ, QuotientModel EK EM) ∞ (MulAction.orbitRel.Quotient K M) :=
    isManifold IK IM hfree
  have hLD : IsLocalDiffeomorph 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree) := isLocalDiffeomorph_sliceProj IK IM hfree
  set L := sliceLin IK IM hfree m with hL
  have ht := isTubeRadius_tubeRadius IK IM hfree m
  have h0 : (0 : QuotientModel EK EM) ∈ tubeBall EK EM (tubeRadius IK IM hfree m) :=
    Metric.mem_ball_self ht.pos
  have hg : IsLocalDiffeomorphAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree ∘ sliceIncl IK IM hfree m) 0 :=
    IsLocalDiffeomorphAt.comp (hf := isLocalDiffeomorphAt_sliceIncl IK IM hfree h0) (hg := hLD _)
  have heq : (Quotient.mk (MulAction.orbitRel K M) ∘ slice IM m L) =ᶠ[𝓝 0]
      (sliceProj IK IM hfree ∘ sliceIncl IK IM hfree m) := by
    filter_upwards [(tubeBall EK EM (tubeRadius IK IM hfree m)).isOpen.mem_nhds h0] with w hw
    exact (sliceProj_sliceIncl IK IM hfree hw).symm
  have hσ : MDifferentiableAt 𝓘(ℝ, QuotientModel EK EM) IM (slice IM m L) 0 :=
    (ht.contMDiffOn_slice.contMDiffAt (Metric.isOpen_ball.mem_nhds h0)).mdifferentiableAt
      (by simp)
  have key : ∀ p : M, p = m →
      Surjective (mfderiv IM 𝓘(ℝ, QuotientModel EK EM) (Quotient.mk (MulAction.orbitRel K M)) p) →
      Surjective (mfderiv IM 𝓘(ℝ, QuotientModel EK EM)
        (Quotient.mk (MulAction.orbitRel K M)) m) := by
    rintro p rfl h
    exact h
  refine key (slice IM m L 0) (slice_zero m L) ?_
  have hπ : MDifferentiableAt IM 𝓘(ℝ, QuotientModel EK EM)
      (Quotient.mk (MulAction.orbitRel K M)) (slice IM m L 0) :=
    ((contMDiff_mk IK IM hfree) _).mdifferentiableAt (by simp)
  have hcomp := mfderiv_comp (0 : QuotientModel EK EM) hπ hσ
  have hcong := heq.mfderiv_eq (I := 𝓘(ℝ, QuotientModel EK EM)) (I' := 𝓘(ℝ, QuotientModel EK EM))
  obtain ⟨e, he⟩ := hg.isInvertible_mfderiv (by simp)
  intro v
  obtain ⟨u, hu⟩ := e.surjective v
  refine ⟨mfderiv 𝓘(ℝ, QuotientModel EK EM) IM (slice IM m L) 0 u, ?_⟩
  have h1 := congrArg (fun T => T u) (hcomp.symm.trans hcong)
  rw [← hu, ← ContinuousLinearEquiv.coe_coe]
  rw [he]
  exact h1

/-- **The projection is a submersion.** -/
theorem isSubmersion_mk :
    letI := chartedSpace IK IM hfree
    Manifold.IsSubmersion IM 𝓘(ℝ, QuotientModel EK EM) ∞ (Quotient.mk (MulAction.orbitRel K M)) := by
  let := chartedSpace IK IM hfree
  have : IsManifold 𝓘(ℝ, QuotientModel EK EM) ∞ (MulAction.orbitRel.Quotient K M) :=
    isManifold IK IM hfree
  exact ((contMDiff_mk IK IM hfree).isSubmersionOfComplement_of_surjective_mfderiv (by simp)
    (surjective_mfderiv_mk IK IM hfree)).isSubmersion

include hfree in
/-- **The quotient manifold data** for a smooth, free, proper action. -/
theorem nonempty_quotientManifoldData : Nonempty (QuotientManifoldData IK IM K M) :=
  letI := chartedSpace IK IM hfree
  ⟨{ chartedSpace := chartedSpace IK IM hfree
     isManifold := isManifold IK IM hfree
     isSubmersion := isSubmersion_mk IK IM hfree
     contMDiff_iff := by
       intro EN HN N _ _ _ IN _ _ f
       exact contMDiff_iff_comp_mk IK IM hfree IN f }⟩

end

end CDCompact.QMT
