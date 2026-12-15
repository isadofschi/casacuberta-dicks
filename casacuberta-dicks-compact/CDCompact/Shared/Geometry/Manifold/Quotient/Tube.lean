/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.Quotient.Slice

/-!
# Quotient manifold theorem: tubes from properness

Let `K` act properly on `M` and let `x` be a free point, with a linear
slice `L` as in `CDCompact.QMT.exists_sliceLin`.

* `eventually_mem_of_smul_slice_eq`: (properness) for every neighbourhood `U` of `1`, if `r` is
  small then `g • slice w = slice w'` with `w, w' ∈ ball 0 r` forces `g ∈ U`.
* `IsTubeRadius`: the radii `r` for which the slice map `K × ball 0 r → M` is smooth, a local
  diffeomorphism at every point and **injective**.
* `exists_isTubeRadius`: tube radii exist.
* `IsTubeRadius.isOpenEmbedding`: `w ↦ π (slice x L w)` is an open embedding of `ball 0 r`
  (as `tubeBall r : Opens Q`) into `M ⧸ K`.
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

/-- The projection to the orbit space. -/
local notation "πK" => Quotient.mk (MulAction.orbitRel K M)

/-- The ball of radius `r` in `Q`, as an open set. -/
def tubeBall (EK EM : Type) [NormedAddCommGroup EK] [NormedSpace ℝ EK]
    [NormedAddCommGroup EM] [NormedSpace ℝ EM] (r : ℝ) : TopologicalSpace.Opens (QuotientModel EK EM) :=
  ⟨Metric.ball 0 r, Metric.isOpen_ball⟩

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] in
@[simp]
theorem mem_tubeBall {r : ℝ} {w : QuotientModel EK EM} :
    w ∈ tubeBall EK EM r ↔ w ∈ Metric.ball (0 : QuotientModel EK EM) r :=
  Iff.rfl

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [T2Space M]
  [IsManifold IM ∞ M] [LieGroup IK ∞ K] [BoundarylessManifold IK K] [ContMDiffSMul IK IM ∞ K M] in
/-- **Properness.** For every neighbourhood `U` of `1`, if `r` is small enough then
`g • slice w = slice w'` with `w, w' ∈ ball 0 r` forces `g ∈ U`. -/
theorem eventually_mem_of_smul_slice_eq [ProperSMul K M] {x : M}
    (hx : ∀ k : K, k • x = x → k = 1) (L : QuotientModel EK EM →L[ℝ] EM)
    (hσ : ContinuousAt (slice IM x L) 0) {U : Set K} (hU : U ∈ 𝓝 (1 : K)) :
    ∃ r > (0 : ℝ), ∀ g : K, ∀ w ∈ Metric.ball (0 : QuotientModel EK EM) r,
      ∀ w' ∈ Metric.ball (0 : QuotientModel EK EM) r,
        g • slice IM x L w = slice IM x L w' → g ∈ U := by
  by_contra h
  push Not at h
  have h' : ∀ n : ℕ, ∃ g : K, ∃ w ∈ Metric.ball (0 : QuotientModel EK EM) (1 / ((n : ℝ) + 1)),
      ∃ w' ∈ Metric.ball (0 : QuotientModel EK EM) (1 / ((n : ℝ) + 1)),
        g • slice IM x L w = slice IM x L w' ∧ g ∉ U := fun n => h _ Nat.one_div_pos_of_nat
  choose g w hw w' hw' heq hgU using h'
  have hlim : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hw0 : Tendsto w atTop (𝓝 0) :=
    squeeze_zero_norm (fun n => (mem_ball_zero_iff.1 (hw n)).le) hlim
  have hw0' : Tendsto w' atTop (𝓝 0) :=
    squeeze_zero_norm (fun n => (mem_ball_zero_iff.1 (hw' n)).le) hlim
  have hσ0 : slice IM x L 0 = x := slice_zero x L
  have hσw : Tendsto (fun n => slice IM x L (w n)) atTop (𝓝 x) := by
    have := hσ.tendsto.comp hw0
    rwa [hσ0] at this
  have hσw' : Tendsto (fun n => slice IM x L (w' n)) atTop (𝓝 x) := by
    have := hσ.tendsto.comp hw0'
    rwa [hσ0] at this
  set seq : ℕ → K × M := fun n => (g n, slice IM x L (w n)) with hseq
  set F : K × M → M × M := fun gx => (gx.1 • gx.2, gx.2) with hF
  have hFseq : F ∘ seq = fun n => (slice IM x L (w' n), slice IM x L (w n)) := by
    funext n
    simp only [Function.comp_apply, hF, hseq, heq n]
  have htend : Tendsto (F ∘ seq) atTop (𝓝 (x, x)) := by
    rw [hFseq]
    exact hσw'.prodMk_nhds hσw
  have hmap : MapClusterPt (x, x) (map seq atTop) F := by
    change ClusterPt (x, x) (map F (map seq atTop))
    rw [Filter.map_map]
    exact ClusterPt.of_le_nhds htend
  obtain ⟨⟨k, m⟩, hkm, hcl⟩ :=
    (ProperSMul.isProperMap_smul_pair (G := K) (X := M)).clusterPt_of_mapClusterPt hmap
  have hm : m = x := (Prod.mk.inj hkm).2
  have hk : k • m = x := (Prod.mk.inj hkm).1
  rw [hm] at hk hcl
  have hk1 : k = 1 := hx k hk
  rw [hk1] at hcl
  have hnhds : U ×ˢ (univ : Set M) ∈ 𝓝 ((1 : K), x) :=
    prod_mem_nhds hU univ_mem
  have hfr := hcl.frequently hnhds
  rw [Filter.frequently_map] at hfr
  obtain ⟨n, hn⟩ := hfr.exists
  exact hgU n hn.1

variable (IK IM K) in
/-- **Tube radii.** `r` is a tube radius for the slice `(x, L)` if on `ball 0 r` the slice is
defined and smooth, the slice map `(g, w) ↦ g • slice x L w` is smooth on `K × ball 0 r`, a local
diffeomorphism at each of its points, and injective there. -/
structure IsTubeRadius (x : M) (L : QuotientModel EK EM →L[ℝ] EM) (r : ℝ) : Prop where
  pos : 0 < r
  subset_sliceDomain : Metric.ball (0 : QuotientModel EK EM) r ⊆ sliceDomain IM x L
  contMDiffOn_slice : ContMDiffOn 𝓘(ℝ, QuotientModel EK EM) IM ∞ (slice IM x L)
    (Metric.ball (0 : QuotientModel EK EM) r)
  contMDiffOn_sliceMap : ContMDiffOn (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞
    (sliceMap IM (K := K) x L) (univ ×ˢ Metric.ball (0 : QuotientModel EK EM) r)
  isLocalDiffeomorphAt : ∀ w ∈ Metric.ball (0 : QuotientModel EK EM) r, ∀ g : K,
    IsLocalDiffeomorphAt (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞ (sliceMap IM (K := K) x L) (g, w)
  inj : ∀ g g' : K, ∀ w ∈ Metric.ball (0 : QuotientModel EK EM) r,
    ∀ w' ∈ Metric.ball (0 : QuotientModel EK EM) r,
      g • slice IM x L w = g' • slice IM x L w' → g = g' ∧ w = w'

/-- **Existence of tube radii**: for a free point `x` of a proper action and a
linear slice `L`, the slice map is injective on `K × ball 0 r` for small `r`. -/
theorem exists_isTubeRadius [ProperSMul K M] {x : M} (hx : ∀ k : K, k • x = x → k = 1)
    {L : QuotientModel EK EM →L[ℝ] EM} (hL : Injective L)
    (hc : IsCompl ((𝔞).orbitTangent x : Submodule ℝ EM) (LinearMap.range L.toLinearMap)) :
    ∃ r, IsTubeRadius IK IM K x L r := by
  obtain ⟨r₀, hr₀, hsub, hσ, hΦ, hloc⟩ := exists_ball_slice (IK := IK) hx hL hc
  obtain ⟨Φ, h10, hEq⟩ := isLocalDiffeomorphAt_sliceMap (IK := IK) hx hL hc
  have hsrc : Φ.source ∈ 𝓝 ((1 : K), (0 : QuotientModel EK EM)) :=
    Φ.open_source.mem_nhds h10
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hsrc
  obtain ⟨ρ, hρ, hρV⟩ := Metric.mem_nhds_iff.1 hV
  have hσc : ContinuousAt (slice IM x L) 0 :=
    (hσ.continuousOn).continuousAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hr₀))
  obtain ⟨r₁, hr₁, hU₁⟩ := eventually_mem_of_smul_slice_eq hx L hσc hU
  set r := min r₀ (min ρ r₁) with hr
  have hrr₀ : r ≤ r₀ := min_le_left _ _
  have hrρ : r ≤ ρ := (min_le_right _ _).trans (min_le_left _ _)
  have hrr₁ : r ≤ r₁ := (min_le_right _ _).trans (min_le_right _ _)
  have hball₀ : Metric.ball (0 : QuotientModel EK EM) r ⊆ Metric.ball 0 r₀ :=
    Metric.ball_subset_ball hrr₀
  refine ⟨r, ⟨lt_min hr₀ (lt_min hρ hr₁), hball₀.trans hsub, hσ.mono hball₀,
    hΦ.mono (prod_mono subset_rfl hball₀), fun w hw g => hloc w (hball₀ hw) g, ?_⟩⟩
  intro g g' w hw w' hw' hgg
  have hh : (g'⁻¹ * g) • slice IM x L w = slice IM x L w' := by
    rw [mul_smul, hgg, inv_smul_smul]
  have hhU : g'⁻¹ * g ∈ U :=
    hU₁ _ w (Metric.ball_subset_ball hrr₁ hw) w' (Metric.ball_subset_ball hrr₁ hw') hh
  have hp₁ : (g'⁻¹ * g, w) ∈ Φ.source :=
    hUV ⟨hhU, hρV (Metric.ball_subset_ball hrρ hw)⟩
  have hp₂ : ((1 : K), w') ∈ Φ.source :=
    hUV ⟨mem_of_mem_nhds hU, hρV (Metric.ball_subset_ball hrρ hw')⟩
  have hval : Φ.toPartialEquiv (g'⁻¹ * g, w) = Φ.toPartialEquiv ((1 : K), w') := by
    rw [← hEq hp₁, ← hEq hp₂]
    change (g'⁻¹ * g) • slice IM x L w = (1 : K) • slice IM x L w'
    rw [one_smul, hh]
  have hinj := Φ.toPartialEquiv.injOn hp₁ hp₂ hval
  have h1 : g'⁻¹ * g = 1 := (Prod.mk.inj hinj).1
  exact ⟨(inv_mul_eq_one.1 h1).symm, (Prod.mk.inj hinj).2⟩

namespace IsTubeRadius

variable [ProperSMul K M] {x : M} {L : QuotientModel EK EM →L[ℝ] EM} {r : ℝ}

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [LieGroup IK ∞ K]
  [BoundarylessManifold IK K] [T2Space M] [IsManifold IM ∞ M] [ContMDiffSMul IK IM ∞ K M]
  [ProperSMul K M] in
/-- The slice map sends open subsets of `K × ball 0 r` to open sets. -/
theorem isOpen_image_sliceMap (h : IsTubeRadius IK IM K x L r)
    {V : Set (K × QuotientModel EK EM)} (hV : IsOpen V)
    (hVr : V ⊆ univ ×ˢ Metric.ball (0 : QuotientModel EK EM) r) :
    IsOpen (sliceMap IM (K := K) x L '' V) := by
  have hloc : IsLocalDiffeomorphOn (IK.prod 𝓘(ℝ, QuotientModel EK EM)) IM ∞
      (sliceMap IM (K := K) x L) V := fun p =>
    h.isLocalDiffeomorphAt p.1.2 (hVr p.2).2 p.1.1
  have hlh := hloc.isLocalHomeomorphOn
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨p, hp, rfl⟩
  rw [← hlh.map_nhds_eq hp]
  exact image_mem_map (hV.mem_nhds hp)

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [LieGroup IK ∞ K]
  [BoundarylessManifold IK K] [T2Space M] [IsManifold IM ∞ M] [ContMDiffSMul IK IM ∞ K M] in
/-- The saturation of the slice over an open subset of `ball 0 r` is open in `M ⧸ K`. -/
theorem isOpen_image_mk_slice (h : IsTubeRadius IK IM K x L r)
    {V : Set (QuotientModel EK EM)} (hV : IsOpen V)
    (hVr : V ⊆ Metric.ball (0 : QuotientModel EK EM) r) :
    IsOpen ((fun w => πK (slice IM x L w)) '' V) := by
  have hset : (fun w => πK (slice IM x L w)) '' V =
      πK '' (sliceMap IM (K := K) x L '' (univ ×ˢ V)) := by
    ext q
    constructor
    · rintro ⟨w, hw, rfl⟩
      refine ⟨sliceMap IM (K := K) x L (1, w), ⟨(1, w), ⟨mem_univ _, hw⟩, rfl⟩, ?_⟩
      change πK ((1 : K) • slice IM x L w) = _
      rw [one_smul]
    · rintro ⟨_, ⟨⟨g, w⟩, ⟨-, hw⟩, rfl⟩, rfl⟩
      refine ⟨w, hw, ?_⟩
      change πK (slice IM x L w) = πK (g • slice IM x L w)
      apply Quotient.sound
      change slice IM x L w ∈ MulAction.orbit K (g • slice IM x L w)
      exact ⟨g⁻¹, inv_smul_smul g _⟩
  rw [hset]
  exact isOpenMap_quotient_mk'_mul _
    (h.isOpen_image_sliceMap (isOpen_univ.prod hV) (prod_mono subset_rfl hVr))

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [LieGroup IK ∞ K]
  [BoundarylessManifold IK K] [T2Space M] [IsManifold IM ∞ M] [ContMDiffSMul IK IM ∞ K M]
  [ProperSMul K M] in
/-- Points of the slice over `ball 0 r` in the same orbit are equal. -/
theorem eq_of_mk_eq (h : IsTubeRadius IK IM K x L r)
    {w w' : QuotientModel EK EM} (hw : w ∈ Metric.ball (0 : QuotientModel EK EM) r)
    (hw' : w' ∈ Metric.ball (0 : QuotientModel EK EM) r)
    (heq : πK (slice IM x L w) = πK (slice IM x L w')) : w = w' := by
  have hrel := Quotient.exact heq
  obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.1 (MulAction.orbitRel_apply.1 hrel)
  have := h.inj g 1 w' hw' w hw (by rw [one_smul]; exact hg)
  exact this.2.symm

omit [FiniteDimensional ℝ EK] [FiniteDimensional ℝ EM] [IM.Boundaryless] [LieGroup IK ∞ K]
  [BoundarylessManifold IK K] [T2Space M] [IsManifold IM ∞ M] [ContMDiffSMul IK IM ∞ K M] in
/-- **The slice is an open embedding into the orbit space**:
`w ↦ π (slice x L w)` on `ball 0 r`. -/
theorem isOpenEmbedding (h : IsTubeRadius IK IM K x L r) :
    IsOpenEmbedding (fun w : tubeBall EK EM r => πK (slice IM x L (w : QuotientModel EK EM))) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact (continuous_quot_mk.comp_continuousOn h.contMDiffOn_slice.continuousOn).comp_continuous
      continuous_subtype_val fun w => w.2
  · intro a b hab
    exact Subtype.ext (h.eq_of_mk_eq a.2 b.2 hab)
  · intro V hV
    have hV' : IsOpen (((↑) : tubeBall EK EM r → QuotientModel EK EM) '' V) :=
      (tubeBall EK EM r).isOpen.isOpenMap_subtype_val V hV
    have := h.isOpen_image_mk_slice hV' (by rintro _ ⟨w, -, rfl⟩; exact w.2)
    rwa [image_image] at this

end IsTubeRadius

end

end CDCompact.QMT
