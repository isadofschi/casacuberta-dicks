/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Quotient.Descent
import CDCompact.Shared.Geometry.Manifold.Quotient.OrientLinear
import CDCompact.Shared.Geometry.Manifold.Quotient.OrientDescent

/-!
# The quotient manifold theorem: orientability of the quotient

Let `K` be a connected Lie group acting smoothly, freely and properly on an oriented manifold `M`
(orientation `oM`), and write `Q = QuotientModel EK EM`, `Φx (g, w) = g • slice x w`.

* `oK = rightOrientation` (`OrientLinear.lean`), `oQ` the standard orientation of the vector space `Q`.
* `sliceOrient x = ± oQ`: the sign is chosen so that `Φx` preserves `oK × sliceOrient x → oM` at
  `(1, 0)`; since `K × ball` is connected (`K` connected), `Φx` then preserves orientation on all
  of `K × ball` (`sliceOrient_spec`). This is the only use of connectedness of `K`.
* `exists_deck`: over a common orbit, the slice transition `ψ` (with
  `Φy⁻¹ ∘ Φx (g, w) = (g * κ w, ψ w)`) preserves `sliceOrient x → sliceOrient y`, by the
  triangular sign rule (`IsOrientationPreservingAt.of_prod_of_triangular`) and invariance of `oK`
  under right translations.
* `orientable_chartedSpace`: the orientations `sliceOrient x` descend along the local
  diffeomorphisms `sliceProj ∘ sliceIncl x` to an orientation of `M ⧸ K` with the charts of
  `CDCompact.QMT.chartedSpace` (`exists_orientation_of_cover`).
* `quotientOrientable`: for an arbitrary `QuotientManifoldData d`, the identity
  is smooth in both directions between `d`'s charts and ours (`d.contMDiff_iff`,
  `contMDiff_iff_comp_mk`), so orientability transports (`orientable_of_contMDiff_inverse`).
-/

open Function Set Filter Manifold Topology Module
open scoped ContDiff Manifold

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.QMT

noncomputable section

open TauCeti.Manifold.Orientation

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

/-- The model of the quotient. -/
local notation "𝐐" => QuotientModel EK EM

omit [BoundarylessManifold IK K] [ProperSMul K M] in
include IK IM hfree in
/-- At a point of `M`, `dim M = dim K + dim Q`. -/
theorem finrank_eq_add (x : M) :
    finrank ℝ EM = finrank ℝ EK + finrank ℝ (QuotientModel EK EM) := by
  have h1 := finrank_orbitTangent_of_free IK IM (fun k => hfree k x)
  have h2 : finrank ℝ ((TauCeti.InfinitesimalAction.fundamental IK K IM M).orbitTangent x) ≤
      finrank ℝ EM := Submodule.finrank_le _
  have hQ : finrank ℝ (QuotientModel EK EM) = finrank ℝ EM - finrank ℝ EK := by
    change finrank ℝ (EuclideanSpace ℝ (Fin _)) = _
    rw [finrank_euclideanSpace_fin]
  omega

variable (EK EM) in
/-- The standard orientation of `Q`. -/
def oQ : TauCeti.Manifold.Orientation 𝓘(ℝ, QuotientModel EK EM) (QuotientModel EK EM)
    (Fin (finrank ℝ (QuotientModel EK EM))) :=
  model (I := 𝓘(ℝ, QuotientModel EK EM)) (Module.finBasis ℝ (QuotientModel EK EM)).orientation
    (Fintype.card_fin _)

variable (hdim : finrank ℝ EM = finrank ℝ EK + finrank ℝ (QuotientModel EK EM))
  (oM : TauCeti.Manifold.Orientation IM M (Fin (finrank ℝ EM)))

/-- `oM`, reindexed by `Fin (dim K + dim Q)`. -/
def oM' : TauCeti.Manifold.Orientation IM M (Fin (finrank ℝ EK + finrank ℝ (QuotientModel EK EM))) :=
  oM.reindex (finCongr hdim)

/-- **The slice orientations** `± oQ`, with the sign making the slice map preserve orientation at
`(1, 0)`. -/
def sliceOrient (x : M) : TauCeti.Manifold.Orientation 𝓘(ℝ, QuotientModel EK EM)
    (QuotientModel EK EM) (Fin (finrank ℝ (QuotientModel EK EM))) := by
  classical
  exact if IsOrientationPreservingAt ((rightOrientation (I := IK) (G := K)).prod (oQ EK EM))
      (oM' IM hdim oM) (sliceMap IM (K := K) x (sliceLin IK IM hfree x)) ((1 : K), 0) then oQ EK EM
    else -oQ EK EM

/-- The slice map preserves `oK × sliceOrient x → oM` at `(1, 0)` (choice of the sign). -/
theorem sliceOrient_one (x : M) :
    IsOrientationPreservingAt
      ((rightOrientation (I := IK) (G := K)).prod (sliceOrient IK IM hfree hdim oM x))
      (oM' IM hdim oM) (sliceMap IM (K := K) x (sliceLin IK IM hfree x)) ((1 : K), 0) := by
  have ht := isTubeRadius_tubeRadius IK IM hfree x
  have h0 : (0 : QuotientModel EK EM) ∈ Metric.ball (0 : QuotientModel EK EM)
      (tubeRadius IK IM hfree x) := Metric.mem_ball_self ht.pos
  by_cases h : IsOrientationPreservingAt ((rightOrientation (I := IK) (G := K)).prod (oQ EK EM))
      (oM' IM hdim oM) (sliceMap IM (K := K) x (sliceLin IK IM hfree x)) ((1 : K), 0)
  · have hs : sliceOrient IK IM hfree hdim oM x = oQ EK EM := by
      unfold sliceOrient
      simp only [h, ite_true]
    rw [hs]
    exact h
  · have hrev : IsOrientationReversingAt
        ((rightOrientation (I := IK) (G := K)).prod (oQ EK EM)) (oM' IM hdim oM)
        (sliceMap IM (K := K) x (sliceLin IK IM hfree x)) ((1 : K), 0) :=
      ((ht.isLocalDiffeomorphAt 0 h0 1).isOrientationPreservingAt_or_isOrientationReversingAt
        (by simp) _ _).resolve_left h
    have hs : sliceOrient IK IM hfree hdim oM x = -oQ EK EM := by
      unfold sliceOrient
      simp only [h, ite_false]
    rw [hs, prod_neg_right, isOrientationPreservingAt_neg_left]
    exact hrev

/-- **The slice maps preserve orientation** `oK × sliceOrient x → oM` on all of `K × ball`
(connectedness of `K`). -/
theorem sliceOrient_spec [ConnectedSpace K] (x : M) (g : K) (w : QuotientModel EK EM)
    (hw : w ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x)) :
    IsOrientationPreservingAt
      ((rightOrientation (I := IK) (G := K)).prod (sliceOrient IK IM hfree hdim oM x))
      (oM' IM hdim oM) (sliceMap IM (K := K) x (sliceLin IK IM hfree x)) (g, w) := by
  have ht := isTubeRadius_tubeRadius IK IM hfree x
  have h0 : (0 : QuotientModel EK EM) ∈ Metric.ball (0 : QuotientModel EK EM)
      (tubeRadius IK IM hfree x) := Metric.mem_ball_self ht.pos
  have hconn : IsPreconnected
      (univ ×ˢ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x) :
        Set (K × QuotientModel EK EM)) :=
    isPreconnected_univ.prod (convex_ball (0 : QuotientModel EK EM) _).isPreconnected
  have : NeZero (∞ : WithTop ℕ∞) := ⟨by simp⟩
  exact isOrientationPreservingAt_of_isPreconnected (n := ∞)
    hconn (fun p hp => ht.isLocalDiffeomorphAt p.2 hp.2 p.1)
    (⟨mem_univ _, h0⟩ : ((1 : K), (0 : QuotientModel EK EM)) ∈
      (univ ×ˢ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x) :
        Set (K × QuotientModel EK EM)))
    (sliceOrient_one IK IM hfree hdim oM x) (g, w) ⟨mem_univ g, hw⟩

/-- **Slice transitions preserve the slice orientations.** If `π (slice x a) = π (slice y b)`,
there is a map `ψ` with `ψ a = b`, preserving `sliceOrient x → sliceOrient y` at `a`, with
`π (slice y (ψ w)) = π (slice x w)` (and `ψ w` in the ball of `y`) for `w` near `a`. -/
theorem exists_deck [ConnectedSpace K] {x y : M} {a b : QuotientModel EK EM}
    (ha : a ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x))
    (hb : b ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree y))
    (hab : πK (slice IM x (sliceLin IK IM hfree x) a) = πK (slice IM y (sliceLin IK IM hfree y) b)) :
    ∃ ψ : QuotientModel EK EM → QuotientModel EK EM, ψ a = b ∧
      IsOrientationPreservingAt (sliceOrient IK IM hfree hdim oM x)
        (sliceOrient IK IM hfree hdim oM y) ψ a ∧
      ∀ᶠ w in 𝓝 a, ψ w ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree y) ∧
        πK (slice IM y (sliceLin IK IM hfree y) (ψ w)) = πK (slice IM x (sliceLin IK IM hfree x) w) := by
  set Lx := sliceLin IK IM hfree x with hLx
  set Ly := sliceLin IK IM hfree y with hLy
  have htx := isTubeRadius_tubeRadius IK IM hfree x
  have hty := isTubeRadius_tubeRadius IK IM hfree y
  obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.1 (MulAction.orbitRel_apply.1 (Quotient.exact hab))
  have hD := hty.isLocalDiffeomorphAt b hb g
  set ℓ := hD.localInverse with hℓ
  have hgx : sliceMap IM (K := K) y Ly (g, b) = slice IM x Lx a := hg
  have hsrc : slice IM x Lx a ∈ ℓ.source := by
    rw [← hgx]
    exact hD.localInverse_mem_source
  have hℓa : ℓ (slice IM x Lx a) = (g, b) := by
    rw [← hgx]
    exact hD.localInverse_left_inv hD.localInverse_mem_target
  have hℓsm : ContMDiffAt IM (IK.prod 𝓘(ℝ, QuotientModel EK EM)) ∞ ℓ (slice IM x Lx a) := by
    rw [← hgx]
    exact hD.contMDiffAt_localInverse
  have hσx : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IM ∞ (slice IM x Lx) a :=
    htx.contMDiffOn_slice.contMDiffAt (Metric.isOpen_ball.mem_nhds ha)
  have hℓσ : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) (IK.prod 𝓘(ℝ, QuotientModel EK EM)) ∞
      (fun w => ℓ (slice IM x Lx w)) a := hℓsm.comp a hσx
  set κ : QuotientModel EK EM → K := fun w => (ℓ (slice IM x Lx w)).1 with hκdef
  set ψ : QuotientModel EK EM → QuotientModel EK EM := fun w => (ℓ (slice IM x Lx w)).2
    with hψdef
  have hκ : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) IK ∞ κ a := contMDiffAt_fst.comp a hℓσ
  have hψ : ContMDiffAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞ ψ a :=
    contMDiffAt_snd.comp a hℓσ
  have hψa : ψ a = b := by
    change (ℓ (slice IM x Lx a)).2 = b
    rw [hℓa]
  have hψb : ψ a ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree y) := by
    rw [hψa]
    exact hb
  have hev : ∀ᶠ w in 𝓝 a, slice IM x Lx w ∈ ℓ.source ∧
      ψ w ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree y) :=
    Filter.Eventually.and (hσx.continuousAt.preimage_mem_nhds (ℓ.open_source.mem_nhds hsrc))
      (hψ.continuousAt.preimage_mem_nhds (Metric.isOpen_ball.mem_nhds hψb))
  have hright : ∀ m ∈ ℓ.source, (ℓ m).1 • slice IM y Ly (ℓ m).2 = m := fun m hm =>
    hD.localInverse_right_inv hm
  -- The transition map of the slice maps, triangular in `K × Q`.
  set F : K × QuotientModel EK EM → K × QuotientModel EK EM := fun p => (p.1 * κ p.2, ψ p.2)
    with hFdef
  have hcomp : (sliceMap IM (K := K) y Ly ∘ F) =ᶠ[𝓝 ((1 : K), a)] sliceMap IM (K := K) x Lx := by
    have h1 : ∀ᶠ p : K × QuotientModel EK EM in 𝓝 ((1 : K), a), slice IM x Lx p.2 ∈ ℓ.source :=
      (continuous_snd.tendsto ((1 : K), a)).eventually (hev.mono fun w hw => hw.1)
    filter_upwards [h1] with p hp
    change (p.1 * κ p.2) • slice IM y Ly (ψ p.2) = p.1 • slice IM x Lx p.2
    rw [mul_smul]
    congr 1
    exact hright _ hp
  have hΦx := sliceOrient_spec IK IM hfree hdim oM x 1 a ha
  have hΦy : IsOrientationPreservingAt
      ((rightOrientation (I := IK) (G := K)).prod (sliceOrient IK IM hfree hdim oM y))
      (oM' IM hdim oM) (sliceMap IM (K := K) y Ly) (F ((1 : K), a)) :=
    sliceOrient_spec IK IM hfree hdim oM y (1 * κ a) (ψ a) hψb
  have hFsm : ContMDiffAt (IK.prod 𝓘(ℝ, QuotientModel EK EM)) (IK.prod 𝓘(ℝ, QuotientModel EK EM))
      ∞ F ((1 : K), a) :=
    (contMDiffAt_fst.mul (hκ.comp ((1 : K), a) contMDiffAt_snd)).prodMk
      (hψ.comp ((1 : K), a) contMDiffAt_snd)
  have hFpres : IsOrientationPreservingAt
      ((rightOrientation (I := IK) (G := K)).prod (sliceOrient IK IM hfree hdim oM x))
      ((rightOrientation (I := IK) (G := K)).prod (sliceOrient IK IM hfree hdim oM y))
      F ((1 : K), a) :=
    IsOrientationPreservingAt.of_comp hΦy (isOrientationPreservingAt_congr hΦx hcomp.symm)
      (hFsm.mdifferentiableAt (by simp))
  have hψpres := IsOrientationPreservingAt.of_prod_of_triangular (F := F) (a := (· * κ a))
    (φ := ψ) (p := ((1 : K), a)) hFpres
    (isOrientationPreservingAt_mul_right (I := IK) (κ a) (1 : K))
    (hψ.mdifferentiableAt (by simp)) (.of_forall fun _ => rfl) (.of_forall fun _ => rfl)
  refine ⟨ψ, hψa, hψpres, ?_⟩
  filter_upwards [hev] with w hw
  refine ⟨hw.2, ?_⟩
  apply Quotient.sound
  change slice IM y Ly (ψ w) ∈ MulAction.orbit K (slice IM x Lx w)
  exact ⟨(ℓ (slice IM x Lx w)).1⁻¹, inv_smul_eq_iff.2 (hright _ hw.1).symm⟩

include hdim oM in
/-- **The orbit space is orientable** with the charts of `CDCompact.QMT.chartedSpace`, when `M` is
oriented and `K` is connected. -/
theorem orientable_chartedSpace [ConnectedSpace K] :
    letI := chartedSpace IK IM hfree
    TauCeti.Orientable 𝓘(ℝ, QuotientModel EK EM) (MulAction.orbitRel.Quotient K M) := by
  letI := chartedSpace IK IM hfree
  have : IsManifold 𝓘(ℝ, QuotientModel EK EM) ∞ (MulAction.orbitRel.Quotient K M) :=
    isManifold IK IM hfree
  have : NeZero (∞ : WithTop ℕ∞) := ⟨by simp⟩
  have hLD : IsLocalDiffeomorph 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞
      (sliceProj IK IM hfree) := isLocalDiffeomorph_sliceProj IK IM hfree
  let f : M → QuotientModel EK EM → MulAction.orbitRel.Quotient K M := fun x =>
    sliceProj IK IM hfree ∘ sliceIncl IK IM hfree x
  have hf : ∀ x, ∀ w ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x),
      IsLocalDiffeomorphAt 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, QuotientModel EK EM) ∞ (f x) w :=
    fun x w hw => IsLocalDiffeomorphAt.comp (hf := isLocalDiffeomorphAt_sliceIncl IK IM hfree hw)
      (hg := hLD _)
  have hfval : ∀ x, ∀ w ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x),
      f x w = πK (slice IM x (sliceLin IK IM hfree x) w) := fun x w hw =>
    sliceProj_sliceIncl IK IM hfree hw
  have hcov : ∀ q, ∃ x, ∃ w ∈ Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x),
      f x w = q := by
    intro q
    have h0 : (0 : QuotientModel EK EM) ∈ Metric.ball (0 : QuotientModel EK EM)
        (tubeRadius IK IM hfree (Quotient.out q)) :=
      Metric.mem_ball_self (isTubeRadius_tubeRadius IK IM hfree _).pos
    refine ⟨Quotient.out q, 0, h0, ?_⟩
    rw [hfval _ _ h0, slice_zero]
    exact Quotient.out_eq q
  obtain ⟨oX, -⟩ := exists_orientation_of_cover (I := 𝓘(ℝ, QuotientModel EK EM))
    (I' := 𝓘(ℝ, QuotientModel EK EM)) (n := ∞) f
    (fun x => Metric.ball (0 : QuotientModel EK EM) (tubeRadius IK IM hfree x))
    (sliceOrient IK IM hfree hdim oM) (fun _ => Metric.isOpen_ball) hf hcov
    (fun x y a b ha hb hab => by
      obtain ⟨ψ, hψa, hψ, hev⟩ := exists_deck IK IM hfree hdim oM ha hb
        (by rw [← hfval x a ha, ← hfval y b hb]; exact hab)
      refine map_eq_of_deck (hf x a ha) (hf y b hb) hψa hψ ?_
      filter_upwards [hev, Metric.isOpen_ball.mem_nhds ha] with w hw hwa
      rw [Function.comp_apply, hfval y _ hw.1, hfval x _ hwa]
      exact hw.2)
    (Fintype.card_fin _)
  exact ⟨⟨oX⟩⟩

end

/-- **The orientability clause of the quotient manifold theorem** (as used in [SC25, Thm. 4.7]):
under the hypotheses of `quotientManifoldTheorem`,
for every quotient-manifold datum `d` on `M ⧸ K`, if `M` is orientable and `K` is connected, then
`M ⧸ K` (with the charts of `d`) is orientable. -/
theorem quotientOrientable :
    ∀ (EK : Type) [NormedAddCommGroup EK] [NormedSpace ℝ EK] [FiniteDimensional ℝ EK]
      (HK : Type) [TopologicalSpace HK] (IK : ModelWithCorners ℝ EK HK)
      (EM : Type) [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
      (HM : Type) [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [IM.Boundaryless]
      (K : Type) [Group K] [TopologicalSpace K] [ChartedSpace HK K] [LieGroup IK ∞ K]
      [BoundarylessManifold IK K]
      (M : Type) [TopologicalSpace M] [T2Space M] [ChartedSpace HM M] [IsManifold IM ∞ M]
      [BoundarylessManifold IM M]
      [MulAction K M] [ContMDiffSMul IK IM ∞ K M] [ProperSMul K M],
      (∀ (k : K) (x : M), k • x = x → k = 1) →
      ∀ d : QuotientManifoldData IK IM K M,
        TauCeti.Orientable IM M → ConnectedSpace K →
          letI := d.chartedSpace
          TauCeti.Orientable 𝓘(ℝ, QuotientModel EK EM) (MulAction.orbitRel.Quotient K M) := by
  intro EK _ _ _ HK _ IK EM _ _ _ HM _ IM _ K _ _ _ _ _ M _ _ _ _ _ _ _ _ hfree d hM hK
  obtain ⟨oM⟩ := hM.nonempty_orientation
  have : NeZero (∞ : WithTop ℕ∞) := ⟨by simp⟩
  rcases isEmpty_or_nonempty M with hE | ⟨⟨m₀⟩⟩
  · -- The orbit space is empty.
    letI := d.chartedSpace
    have := d.isManifold
    obtain ⟨oX, -⟩ := exists_orientation_of_cover (I := 𝓘(ℝ, QuotientModel EK EM))
      (I' := 𝓘(ℝ, QuotientModel EK EM)) (P := QuotientModel EK EM) (n := ∞)
      (ι := Fin (finrank ℝ (QuotientModel EK EM))) (J := PEmpty.{1}) (X := MulAction.orbitRel.Quotient K M)
      (fun j => j.elim) (fun j => j.elim) (fun j => j.elim) (fun j => j.elim) (fun j => j.elim)
      (fun q => isEmptyElim (Quotient.out q : M)) (fun j => j.elim) (Fintype.card_fin _)
    exact ⟨⟨oX⟩⟩
  · have hdim := finrank_eq_add IK IM hfree m₀
    have hours := orientable_chartedSpace IK IM hfree hdim oM
    have hf := (letI := chartedSpace IK IM hfree
      (d.contMDiff_iff 𝓘(ℝ, QuotientModel EK EM) (id : MulAction.orbitRel.Quotient K M → _)).2
        (contMDiff_mk IK IM hfree))
    have hg := (letI := d.chartedSpace
      (contMDiff_iff_comp_mk IK IM hfree 𝓘(ℝ, QuotientModel EK EM)
        (id : MulAction.orbitRel.Quotient K M → _)).2 d.isSubmersion.contMDiff)
    exact orientable_of_contMDiff_inverse (cX := d.chartedSpace) (cY := chartedSpace IK IM hfree)
      (hX := d.isManifold) (hY := isManifold IK IM hfree) id id hf hg (fun _ => rfl) (fun _ => rfl)
      hours

end CDCompact.QMT
