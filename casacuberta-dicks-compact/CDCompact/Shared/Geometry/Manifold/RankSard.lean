/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.Geometry.Manifold.Sard.Basic
import TauCeti.Geometry.Manifold.GroupAction.Orbit

/-!
# Rank-deficient maps are not surjective

Let `f : M → N` be a smooth map from a boundaryless Lindelöf manifold. If no point of `M` is a
regular point of `f` (the derivative is nowhere surjective), then `f` is not surjective as soon
as `N` is nonempty. This is Sard's theorem for arbitrary dimensions
(`ContMDiff.dense_isRegularValue` in TauCeti): the regular values are dense, hence there is one,
and it cannot be a value.

The application: if `f` is invariant under an action of a group `H` modelled on `EH` whose orbit
maps `h ↦ h • x` have injective derivative at `1`, then the kernel of `mfderiv f x` contains a
copy of `EH`, so the rank of `f` is at most `dim M - dim H`. If this is `< dim N`, `f` is not
surjective. The injectivity holds for smooth actions at points with trivial stabilizer
(`TauCeti.isImmersion_smul_const_of_stabilizer_eq_bot`).

## Main results

* `CDCompact.RankSard.not_surjective_of_not_isRegularPoint`
* `CDCompact.RankSard.not_surjective_of_finrank_range_lt`
* `CDCompact.RankSard.finrank_range_mfderiv_add_le_of_invariant`
* `CDCompact.RankSard.not_surjective_of_invariant`
* `CDCompact.RankSard.not_surjective_of_invariant_of_free`
-/

open Function Module Set
open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.RankSard

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {HM : Type*} [TopologicalSpace HM] {I : ModelWithCorners ℝ E HM}
  {M : Type*} [TopologicalSpace M] [ChartedSpace HM M]
  {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  {HN : Type*} [TopologicalSpace HN] {J : ModelWithCorners ℝ E' HN}
  {N : Type*} [TopologicalSpace N] [ChartedSpace HN N]
  {f : M → N}

section Sard

variable [I.Boundaryless] [LindelofSpace M] [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- **A nowhere-regular smooth map is not surjective.** Let `f : M → N` be smooth, `M`
boundaryless and Lindelöf (e.g. second countable), `N` nonempty, dimensions arbitrary. If no
point of `M` is a regular point of `f`, then `f` is not surjective. -/
theorem not_surjective_of_not_isRegularPoint [Nonempty N] (hf : ContMDiff I J ∞ f)
    (hcrit : ∀ x, ¬ TauCeti.IsRegularPoint I J f x) : ¬ Surjective f := by
  intro hsurj
  have hk : ((finrank ℝ E - finrank ℝ E' + 1 : ℕ) : ℕ∞ω) ≤ ∞ := ENat.LEInfty.out
  obtain ⟨y, hy⟩ := (hf.dense_isRegularValue hk).nonempty
  obtain ⟨x, rfl⟩ := hsurj y
  exact hcrit x (hy.isRegularPoint rfl)

/-- **Rank form.** If the rank of `mfderiv I J f x` is `< dim N` at every point, a smooth map
`f` from a boundaryless Lindelöf manifold to a nonempty manifold is not surjective. -/
theorem not_surjective_of_finrank_range_lt [Nonempty N] (hf : ContMDiff I J ∞ f)
    (hrank : ∀ x, finrank ℝ (mfderiv I J f x).range < finrank ℝ E') : ¬ Surjective f := by
  refine not_surjective_of_not_isRegularPoint hf fun x hx ↦ ?_
  have h := hrank x
  rw [LinearMap.range_eq_top.2 (TauCeti.isRegularPoint_iff.1 hx), finrank_top] at h
  exact lt_irrefl _ h

end Sard

section Invariant

variable {EH : Type*} [NormedAddCommGroup EH] [NormedSpace ℝ EH]
  {HH : Type*} [TopologicalSpace HH] {IH : ModelWithCorners ℝ EH HH}
  {G : Type*} [TopologicalSpace G] [ChartedSpace HH G] [Group G] [MulAction G M]

omit [FiniteDimensional ℝ E'] in
/-- **Rank bound for invariant maps.** If `f` is invariant under `G` and the orbit map of `x`
has injective derivative at `1`, then `rank (mfderiv f x) + dim G ≤ dim M`. No smoothness is
needed. -/
theorem finrank_range_mfderiv_add_le_of_invariant (hinv : ∀ (g : G) (x : M), f (g • x) = f x)
    {x : M} (hinj : Injective (mfderiv IH I (fun g : G ↦ g • x) 1)) :
    finrank ℝ (mfderiv I J f x).range + finrank ℝ EH ≤ finrank ℝ E := by
  -- work at the point `1 • x`, which is the image of `1` under the orbit map
  suffices key : finrank ℝ (mfderiv I J f ((1 : G) • x)).range + finrank ℝ EH ≤ finrank ℝ E by
    rwa [one_smul] at key
  have : FiniteDimensional ℝ (TangentSpace I ((1 : G) • x)) :=
    inferInstanceAs (FiniteDimensional ℝ E)
  have hle : (mfderiv IH I (fun g : G ↦ g • x) 1).range ≤
      (mfderiv I J f ((1 : G) • x)).ker :=
    TauCeti.range_mfderiv_le_ker_mfderiv_of_eventually_eq (I := I) (J := J)
      (K := IH) (f := f) (g := fun g : G ↦ g • x) (y := f x) (p := (1 : G))
      (Filter.Eventually.of_forall fun g ↦ hinv g x)
  have hEH : finrank ℝ EH ≤ finrank ℝ (mfderiv I J f ((1 : G) • x)).ker := by
    have h1 := Submodule.finrank_mono hle
    rw [LinearMap.finrank_range_of_inj hinj] at h1
    exact h1
  have hrn := LinearMap.finrank_range_add_finrank_ker
    (mfderiv I J f ((1 : G) • x)).toLinearMap
  have hT : finrank ℝ (TangentSpace I ((1 : G) • x)) = finrank ℝ E := rfl
  change finrank ℝ (mfderiv I J f ((1 : G) • x)).range +
    finrank ℝ (mfderiv I J f ((1 : G) • x)).ker = _ at hrn
  omega

variable [I.Boundaryless] [LindelofSpace M] [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- **Invariant maps with large orbits are not surjective.** Let `f : M → N` be smooth and
invariant under an action of `G` (modelled on `EH`) whose orbit maps have injective derivative
at `1`. If `dim M < dim N + dim G`, then `f` is not surjective (`N` nonempty, `M` boundaryless
and Lindelöf). -/
theorem not_surjective_of_invariant [Nonempty N] (hf : ContMDiff I J ∞ f)
    (hinv : ∀ (g : G) (x : M), f (g • x) = f x)
    (hinj : ∀ x : M, Injective (mfderiv IH I (fun g : G ↦ g • x) 1))
    (hdim : finrank ℝ E < finrank ℝ E' + finrank ℝ EH) : ¬ Surjective f :=
  not_surjective_of_finrank_range_lt hf fun x ↦ by
    have := finrank_range_mfderiv_add_le_of_invariant (J := J) hinv (hinj x)
    omega

omit [IsManifold I ∞ M] [LindelofSpace M] [I.Boundaryless] [IsManifold J ∞ N] in
/-- For a smooth action of a finite-dimensional Lie group on a Hausdorff manifold, the orbit map
of a point with trivial stabilizer has injective derivative at `1`. -/
theorem injective_mfderiv_smul_const_one [FiniteDimensional ℝ EH] [IH.Boundaryless]
    [I.Boundaryless] [IsManifold I ∞ M] [LieGroup IH ∞ G] [ContMDiffSMul IH I ∞ G M]
    [T2Space M] {x : M} (hx : MulAction.stabilizer G x = ⊥) :
    Injective (mfderiv IH I (fun g : G ↦ g • x) 1) :=
  (TauCeti.isImmersion_smul_const_of_stabilizer_eq_bot hx).isImmersionAt 1
    |>.mfderiv_injective (by simp)

/-- **Free actions.** A smooth map, invariant under a free smooth action of a finite-dimensional
Lie group `G` on a Hausdorff manifold `M`, is not surjective when `dim M < dim N + dim G`. -/
theorem not_surjective_of_invariant_of_free [Nonempty N] [FiniteDimensional ℝ EH]
    [IH.Boundaryless] [LieGroup IH ∞ G] [ContMDiffSMul IH I ∞ G M] [T2Space M]
    (hf : ContMDiff I J ∞ f) (hinv : ∀ (g : G) (x : M), f (g • x) = f x)
    (hfree : ∀ x : M, MulAction.stabilizer G x = ⊥)
    (hdim : finrank ℝ E < finrank ℝ E' + finrank ℝ EH) : ¬ Surjective f :=
  not_surjective_of_invariant (IH := IH) hf hinv
    (fun x ↦ injective_mfderiv_smul_const_one (hfree x)) hdim

end Invariant

end CDCompact.RankSard
