/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Quotient.Statement
import TauCeti.Geometry.Manifold.GroupAction.TransverseSlice
import TauCeti.Geometry.Lie.Subgroup.Stabilizer
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Quotient manifold theorem: chart slices of dimension `dim M - dim K`

Let a Lie group `K` act smoothly on a boundaryless manifold `M` (with
boundaryless model `IM`), and let `x : M` be a free point (`k • x = x → k = 1`). Write
`Q = QuotientModel EK EM = ℝⁿ`, `n = dim M - dim K`.

* `exists_sliceLin`: there is an injective continuous linear map `L : Q → EM` whose range is a
  complement of the orbit tangent space `𝔤 · x` (the isotropy algebra at a free point is trivial,
  so `dim 𝔤 · x = dim K`).
* `slice x L w = φ.symm (φ x + L w)` (`φ = extChartAt IM x`): the chart slice through `x` along
  `range L`, now parametrised by `Q` itself (so no model change `𝓘(ℝ, W) → 𝓘(ℝ, Q)` is needed).
* `isLocalDiffeomorphAt_sliceMap`: the slice map `(g, w) ↦ g • slice x L w : K × Q → M` is a
  smooth local diffeomorphism at `(1, 0)` (TauCeti `isLocalDiffeomorphAt_smul_slice_iff`).
* `exists_ball_slice`: there is `r₀ > 0` such that, on `ball 0 r₀`, the slice is defined (inside
  the chart target) and smooth, the slice map is smooth on `K × ball 0 r₀`, and it is a local
  diffeomorphism at every `(g, w)` with `w ∈ ball 0 r₀`.
-/

open Function Set Filter Manifold Topology
open scoped ContDiff Manifold

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.QMT

noncomputable section

variable {EK : Type} [NormedAddCommGroup EK] [NormedSpace ℝ EK] [FiniteDimensional ℝ EK]
  {HK : Type} [TopologicalSpace HK] {IK : ModelWithCorners ℝ EK HK}
  {EM : Type} [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
  {HM : Type} [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [IM.Boundaryless]
  {K : Type} [Group K] [TopologicalSpace K] [ChartedSpace HK K] [LieGroup IK ∞ K]
  [BoundarylessManifold IK K]
  {M : Type} [TopologicalSpace M] [T2Space M] [ChartedSpace HM M] [IsManifold IM ∞ M]
  [MulAction K M] [ContMDiffSMul IK IM ∞ K M]

/-- The fundamental infinitesimal action of `K` on `M`. -/
local notation "𝔞" => TauCeti.InfinitesimalAction.fundamental IK K IM M

omit [BoundarylessManifold IK K] in
variable (IK IM) in
/-- **The isotropy algebra at a free point is trivial.** -/
theorem isotropy_eq_bot_of_free {x : M} (hx : ∀ k : K, k • x = x → k = 1) :
    (𝔞).isotropy x = ⊥ := by
  have : CompleteSpace EM := FiniteDimensional.complete ℝ EM
  have : T2Space K := IK.t2Space_of_lieGroup ∞
  have hst : MulAction.stabilizer K x = ⊥ :=
    (Subgroup.eq_bot_iff_forall _).2 fun k hk => hx k hk
  have : Subsingleton (MulAction.stabilizer K x) := by
    rw [hst]
    infer_instance
  exact (TauCeti.Lie.discreteTopology_stabilizer_iff_isotropy_eq_bot (I := IK) (I' := IM)).1
    inferInstance

omit [BoundarylessManifold IK K] in
variable (IK IM) in
/-- At a free point the orbit tangent space has dimension `dim K`. -/
theorem finrank_orbitTangent_of_free {x : M} (hx : ∀ k : K, k • x = x → k = 1) :
    Module.finrank ℝ ((𝔞).orbitTangent x) = Module.finrank ℝ EK :=
  (𝔞).finrank_orbitTangent_of_isotropy_eq_bot x (isotropy_eq_bot_of_free IK IM hx)

omit [BoundarylessManifold IK K] in
variable (IK IM) in
/-- **Linear slices at a free point.** There is an injective continuous linear map
`L : ℝ^(dim M - dim K) → EM` whose range is a complement of the orbit tangent space `𝔤 · x`. -/
theorem exists_sliceLin {x : M} (hx : ∀ k : K, k • x = x → k = 1) :
    ∃ L : QuotientModel EK EM →L[ℝ] EM, Injective L ∧
      IsCompl ((𝔞).orbitTangent x : Submodule ℝ EM) (LinearMap.range L.toLinearMap) := by
  obtain ⟨W, hW⟩ := Submodule.exists_isCompl ((𝔞).orbitTangent x : Submodule ℝ EM)
  have hadd := Submodule.finrank_add_eq_of_isCompl hW
  have hT : Module.finrank ℝ (TangentSpace IM x) = Module.finrank ℝ EM := rfl
  rw [hT] at hadd
  have hO : Module.finrank ℝ ((𝔞).orbitTangent x : Submodule ℝ EM) = Module.finrank ℝ EK :=
    finrank_orbitTangent_of_free IK IM hx
  have hdim : Module.finrank ℝ (QuotientModel EK EM) = Module.finrank ℝ W := by
    change Module.finrank ℝ (EuclideanSpace ℝ (Fin _)) = _
    rw [finrank_euclideanSpace_fin]
    omega
  let e : QuotientModel EK EM ≃L[ℝ] W := ContinuousLinearEquiv.ofFinrankEq hdim
  refine ⟨W.subtypeL.comp (e : QuotientModel EK EM →L[ℝ] W), ?_, ?_⟩
  · exact W.injective_subtype.comp e.injective
  · have hr : LinearMap.range
        (W.subtypeL.comp (e : QuotientModel EK EM →L[ℝ] W)).toLinearMap = W := by
      ext v
      constructor
      · rintro ⟨w, rfl⟩
        exact (e w).2
      · intro hv
        exact ⟨e.symm ⟨v, hv⟩, by simp⟩
    rw [hr]
    exact hW

variable (IM) in
/-- **The chart slice** through `x` along the linear map `L`:
`w ↦ φ.symm (φ x + L w)`, `φ = extChartAt IM x`. -/
def slice (x : M) (L : QuotientModel EK EM →L[ℝ] EM) (w : QuotientModel EK EM) : M :=
  (extChartAt IM x).symm (extChartAt IM x x + L w)

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [T2Space M]
  [IsManifold IM ∞ M] in
@[simp]
theorem slice_zero (x : M) (L : QuotientModel EK EM →L[ℝ] EM) : slice IM x L 0 = x := by
  simp [slice]

variable (IM) in
/-- The open set of parameters `w` for which `φ x + L w` lies in the chart target. -/
def sliceDomain (x : M) (L : QuotientModel EK EM →L[ℝ] EM) : Set (QuotientModel EK EM) :=
  (fun w => extChartAt IM x x + L w) ⁻¹' (extChartAt IM x).target

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [T2Space M] [IsManifold IM ∞ M] in
theorem isOpen_sliceDomain (x : M) (L : QuotientModel EK EM →L[ℝ] EM) :
    IsOpen (sliceDomain IM x L) :=
  (isOpen_extChartAt_target x).preimage (continuous_const.add L.continuous)

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [T2Space M]
  [IsManifold IM ∞ M] in
theorem zero_mem_sliceDomain (x : M) (L : QuotientModel EK EM →L[ℝ] EM) :
    (0 : QuotientModel EK EM) ∈ sliceDomain IM x L := by
  simp only [sliceDomain, mem_preimage, map_zero, add_zero]
  exact mem_extChartAt_target x

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [T2Space M] in
/-- The slice is smooth on its domain. -/
theorem contMDiffOn_slice (x : M) (L : QuotientModel EK EM →L[ℝ] EM) :
    ContMDiffOn 𝓘(ℝ, QuotientModel EK EM) IM ∞ (slice IM x L) (sliceDomain IM x L) := by
  have hτ : ContMDiff 𝓘(ℝ, QuotientModel EK EM) 𝓘(ℝ, EM) ∞
      (fun w : QuotientModel EK EM => extChartAt IM x x + L w) :=
    (contDiff_const.add L.contDiff).contMDiff
  exact (contMDiffOn_extChartAt_symm x).comp hτ.contMDiffOn fun _ hw => hw

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [T2Space M] in
/-- The differential of the slice at `0` is `L`. -/
theorem mfderiv_slice_zero (x : M) (L : QuotientModel EK EM →L[ℝ] EM) :
    ⇑(mfderiv 𝓘(ℝ, QuotientModel EK EM) IM (slice IM x L) 0) = ⇑L := by
  set φ := extChartAt IM x with hφ
  set τ : QuotientModel EK EM → EM := fun w => φ x + L w with hτ
  have hτd : HasFDerivAt τ L 0 := L.hasFDerivAt.const_add (φ x)
  have hτ0 : τ 0 = φ x := by simp [hτ]
  have h0t : τ 0 ∈ φ.target := by
    rw [hτ0]
    exact mem_extChartAt_target x
  have hsl : slice IM x L = φ.symm ∘ τ := rfl
  have hsymm : mfderiv 𝓘(ℝ, EM) IM φ.symm (φ x) = ContinuousLinearMap.id ℝ EM := by
    rw [← mfderivWithin_univ, ← IM.range_eq_univ, hφ]
    exact mfderivWithin_range_extChartAt_symm
  have hsymmd : MDifferentiableAt 𝓘(ℝ, EM) IM φ.symm (τ 0) :=
    ((contMDiffOn_extChartAt_symm (n := ∞) x).contMDiffAt
      ((isOpen_extChartAt_target x).mem_nhds h0t)).mdifferentiableAt (by simp)
  rw [hsl, mfderiv_comp (0 : QuotientModel EK EM) hsymmd hτd.hasMFDerivAt.mdifferentiableAt,
    hτd.hasMFDerivAt.mfderiv, hτ0, hsymm]
  rfl

variable (IM) in
/-- The slice map `(g, w) ↦ g • slice x L w`. -/
def sliceMap (x : M) (L : QuotientModel EK EM →L[ℝ] EM) (p : K × QuotientModel EK EM) : M :=
  p.1 • slice IM x L p.2

/-- **The slice map is a local diffeomorphism at `(1, 0)`**, for an injective `L` whose range is
a complement of `𝔤 · x` at a free point `x`. -/
theorem isLocalDiffeomorphAt_sliceMap {x : M} (hx : ∀ k : K, k • x = x → k = 1)
    {L : QuotientModel EK EM →L[ℝ] EM} (hL : Injective L)
    (hc : IsCompl ((𝔞).orbitTangent x : Submodule ℝ EM) (LinearMap.range L.toLinearMap)) :
    IsLocalDiffeomorphAt (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞
      (sliceMap IM (K := K) x L) (1, 0) := by
  have : CompleteSpace EK := FiniteDimensional.complete ℝ EK
  have : CompleteSpace EM := FiniteDimensional.complete ℝ EM
  have hd := mfderiv_slice_zero (IM := IM) x L
  have hx0 : slice IM x L 0 = x := slice_zero x L
  refine (TauCeti.isLocalDiffeomorphAt_smul_slice_iff (G := K) (I := IK)
    (contMDiffOn_slice x L) (isOpen_sliceDomain x L) (zero_mem_sliceDomain x L)).2 ⟨?_, ?_, ?_⟩
  · rw [hx0]
    exact isotropy_eq_bot_of_free IK IM hx
  · rw [hd]
    exact hL
  · have hrange : LinearMap.range
        (mfderiv 𝓘(ℝ, QuotientModel EK EM) IM (slice IM x L) 0).toLinearMap =
        LinearMap.range L.toLinearMap := by
      rw [LinearMap.ext (congrFun hd)]
      rfl
    rw [hrange, hx0]
    exact hc

/-- **Slices of dimension `n` at free points**. There is `r₀ > 0` such that on
`ball 0 r₀` the slice is defined and smooth, the slice map is smooth on `K × ball 0 r₀`, and it is
a local diffeomorphism at every `(g, w)` with `w ∈ ball 0 r₀`. -/
theorem exists_ball_slice {x : M} (hx : ∀ k : K, k • x = x → k = 1)
    {L : QuotientModel EK EM →L[ℝ] EM} (hL : Injective L)
    (hc : IsCompl ((𝔞).orbitTangent x : Submodule ℝ EM) (LinearMap.range L.toLinearMap)) :
    ∃ r₀ > (0 : ℝ), Metric.ball (0 : QuotientModel EK EM) r₀ ⊆ sliceDomain IM x L ∧
      ContMDiffOn 𝓘(ℝ, QuotientModel EK EM) IM ∞ (slice IM x L)
        (Metric.ball (0 : QuotientModel EK EM) r₀) ∧
      ContMDiffOn (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞
        (sliceMap IM (K := K) x L)
        (univ ×ˢ Metric.ball (0 : QuotientModel EK EM) r₀) ∧
      ∀ w ∈ Metric.ball (0 : QuotientModel EK EM) r₀, ∀ g : K,
        IsLocalDiffeomorphAt (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞
          (sliceMap IM (K := K) x L) (g, w) := by
  have hloc := isLocalDiffeomorphAt_sliceMap (IK := IK) hx hL hc
  have hev := IsLocalDiffeomorphAt.eventually_forall_smul_slice (σ := slice IM x L) hloc
  have hev' : ∀ᶠ w in 𝓝 (0 : QuotientModel EK EM), w ∈ sliceDomain IM x L ∧
      ∀ g : K, IsLocalDiffeomorphAt (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞
        (sliceMap IM (K := K) x L) (g, w) :=
    Filter.Eventually.and
      ((isOpen_sliceDomain (IM := IM) x L).mem_nhds (zero_mem_sliceDomain (IM := IM) x L)) hev
  obtain ⟨r₀, hr₀, hball⟩ := Metric.eventually_nhds_iff_ball.1 hev'
  have hsub : Metric.ball (0 : QuotientModel EK EM) r₀ ⊆ sliceDomain IM x L :=
    fun w hw => (hball w hw).1
  have hσ : ContMDiffOn 𝓘(ℝ, QuotientModel EK EM) IM ∞ (slice IM x L)
      (Metric.ball (0 : QuotientModel EK EM) r₀) :=
    (contMDiffOn_slice x L).mono hsub
  refine ⟨r₀, hr₀, hsub, hσ, ?_, fun w hw => (hball w hw).2⟩
  exact (ContMDiffSMul.contMDiff_smul (I := IK) (I' := IM) (n := ∞)).comp_contMDiffOn
    (contMDiffOn_fst.prodMk (hσ.comp (s := univ ×ˢ Metric.ball (0 : QuotientModel EK EM) r₀)
      contMDiffOn_snd fun _ hp => hp.2))

end

end CDCompact.QMT
