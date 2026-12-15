/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.Topology.Homotopy.DeformationRetract
import TauCeti.AlgebraicTopology.FundamentalGroup.HomotopyEquiv
import Mathlib.Analysis.Normed.Module.Seminorm.Basic
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Attaching a disk along a single point

Let `D ⊆ C` be closed sets in a Hausdorff space, and let `φ : Fin n → ℝ → X` be continuous and
injective on the closed unit ball, with image `K`, such that `C = D ∪ K` and `K` meets `D` only in
the point `φ s₀` (`s₀` in the closed ball). Then `D` is a deformation retract of `C`: the inclusion
`D → C` is a homotopy equivalence (`Topology.homotopyEquivOfWhisker`), and so induces isomorphisms
of fundamental groups (`Topology.fundamentalGroup_map_inclusion_bijective_of_whisker`).

The deformation fixes `D` and contracts `K` to `φ s₀` along straight lines in the ball. It is
continuous on the two closed pieces `D` and `K`, on which it agrees since they meet only in
`φ s₀`, which is fixed.

For a CW complex this is the step of adding a new `0`-cell `v` together with a `1`-cell `e`
joining `v` to the old part: `K` is the closed cell of `e` (with `n = 1`), which is an arc since
its two ends are distinct.
-/

open Metric Set Topology unitInterval

namespace Topology

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} {n : ℕ}
  (φ : (Fin n → ℝ) → X) (hφ : ContinuousOn φ (closedBall 0 1)) (hinj : InjOn φ (closedBall 0 1))
  {s₀ : Fin n → ℝ} (hs₀ : s₀ ∈ closedBall (0 : Fin n → ℝ) 1)

include hφ hinj

/-- The closed ball, mapped onto its image by `φ`. -/
noncomputable def whiskerHomeomorph : closedBall (0 : Fin n → ℝ) 1 ≃ₜ φ '' closedBall 0 1 := by
  have : CompactSpace (closedBall (0 : Fin n → ℝ) 1) :=
    isCompact_iff_compactSpace.1 (isCompact_closedBall 0 1)
  have hc : Continuous fun y : closedBall (0 : Fin n → ℝ) 1 ↦ φ y :=
    hφ.comp_continuous continuous_subtype_val fun y ↦ y.2
  have hi : Function.Injective fun y : closedBall (0 : Fin n → ℝ) 1 ↦ φ y :=
    fun a b hab ↦ Subtype.ext (hinj a.2 b.2 hab)
  exact (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr (by ext x; simp [image]))

theorem whiskerHomeomorph_apply (y : closedBall (0 : Fin n → ℝ) 1) :
    (whiskerHomeomorph φ hφ hinj y : X) = φ y :=
  rfl

open Classical in
/-- The inverse of `φ` on its image, extended by `s₀`. -/
noncomputable def whiskerInv (s₀ : Fin n → ℝ) (x : X) : Fin n → ℝ :=
  if hx : x ∈ φ '' closedBall 0 1 then ((whiskerHomeomorph φ hφ hinj).symm ⟨x, hx⟩ : _) else s₀

theorem whiskerInv_mem (x : X) (hx : x ∈ φ '' closedBall 0 1) :
    whiskerInv φ hφ hinj s₀ x ∈ closedBall (0 : Fin n → ℝ) 1 := by
  rw [whiskerInv, dif_pos hx]
  exact Subtype.property _

theorem φ_whiskerInv (x : X) (hx : x ∈ φ '' closedBall 0 1) :
    φ (whiskerInv φ hφ hinj s₀ x) = x := by
  rw [whiskerInv, dif_pos hx, ← whiskerHomeomorph_apply φ hφ hinj, Homeomorph.apply_symm_apply]

theorem whiskerInv_φ {y : Fin n → ℝ} (hy : y ∈ closedBall (0 : Fin n → ℝ) 1) :
    whiskerInv φ hφ hinj s₀ (φ y) = y := by
  have hmem : φ y ∈ φ '' closedBall 0 1 := ⟨y, hy, rfl⟩
  exact hinj (whiskerInv_mem φ hφ hinj (s₀ := s₀) _ hmem) hy (φ_whiskerInv φ hφ hinj _ hmem)

theorem continuousOn_whiskerInv :
    ContinuousOn (whiskerInv φ hφ hinj s₀) (φ '' closedBall 0 1) := by
  rw [continuousOn_iff_continuous_domRestrict]
  have : (φ '' closedBall 0 1).domRestrict (whiskerInv φ hφ hinj s₀) =
      fun x ↦ ((whiskerHomeomorph φ hφ hinj).symm x : Fin n → ℝ) := by
    funext x
    change whiskerInv φ hφ hinj s₀ x = _
    rw [whiskerInv, dif_pos x.2]
  rw [this]
  fun_prop

include hs₀

/-- The deformation of `C = D ∪ φ(ball)`: the identity on `D`, and the straight-line contraction
to `s₀` on the ball. -/
noncomputable def whiskerDeform (D : Set X) (C : Set X) (p : I × C) : X := by
  classical
  exact if (p.2 : X) ∈ D then p.2 else
    φ (AffineMap.lineMap (whiskerInv φ hφ hinj s₀ p.2) s₀ (p.1 : ℝ))

variable (hD : IsClosed D) (hC : C = D ∪ φ '' closedBall 0 1)
  (hDK : D ∩ φ '' closedBall 0 1 ⊆ {φ s₀}) (hs₀D : φ s₀ ∈ D)

omit hφ hinj in
theorem lineMap_mem {y : Fin n → ℝ} (hy : y ∈ closedBall (0 : Fin n → ℝ) 1) (t : I) :
    AffineMap.lineMap y s₀ (t : ℝ) ∈ closedBall (0 : Fin n → ℝ) 1 :=
  (convex_closedBall 0 1).lineMap_mem hy hs₀ ⟨t.2.1, t.2.2⟩

include hD hC hDK hs₀D in
theorem continuous_whiskerDeform : Continuous (whiskerDeform φ hφ hinj (s₀ := s₀) D C) := by
  set K := φ '' closedBall (0 : Fin n → ℝ) 1
  have hK : IsClosed K := ((isCompact_closedBall 0 1).image_of_continuousOn hφ).isClosed
  let G : I × C → X := fun p ↦
    φ (AffineMap.lineMap (whiskerInv φ hφ hinj s₀ p.2) s₀ (p.1 : ℝ))
  have hS1 : IsClosed {p : I × C | (p.2 : X) ∈ D} :=
    hD.preimage (continuous_subtype_val.comp continuous_snd)
  have hS2 : IsClosed {p : I × C | (p.2 : X) ∈ K} :=
    hK.preimage (continuous_subtype_val.comp continuous_snd)
  have hcov : univ ⊆ {p : I × C | (p.2 : X) ∈ D} ∪ {p : I × C | (p.2 : X) ∈ K} := by
    rintro ⟨t, x⟩ -
    exact hC.le x.2
  rw [← continuousOn_univ]
  refine ContinuousOn.mono (ContinuousOn.union_of_isClosed ?_ ?_ hS1 hS2) hcov
  · refine (continuous_subtype_val.comp continuous_snd).continuousOn.congr fun p hp ↦ ?_
    simp only [whiskerDeform, if_pos (show (p.2 : X) ∈ D from hp), Function.comp_apply]
  · -- On `K` the deformation is `G`, also at the single point `φ s₀` of `K ∩ D`.
    have hGc : ContinuousOn G {p : I × C | (p.2 : X) ∈ K} := by
      have hinv : ContinuousOn (fun p : I × C ↦ whiskerInv φ hφ hinj s₀ p.2)
          {p : I × C | (p.2 : X) ∈ K} :=
        (continuousOn_whiskerInv φ hφ hinj).comp
          (continuous_subtype_val.comp continuous_snd).continuousOn fun p hp ↦ hp
      have hline : ContinuousOn (fun p : I × C ↦
          AffineMap.lineMap (whiskerInv φ hφ hinj s₀ p.2) s₀ (p.1 : ℝ))
          {p : I × C | (p.2 : X) ∈ K} := by
        have h1 : ContinuousOn (fun p : I × C ↦ ((p.1 : ℝ))) {p : I × C | (p.2 : X) ∈ K} :=
          (continuous_subtype_val.comp continuous_fst).continuousOn
        simp only [AffineMap.lineMap_apply_module]
        exact ((continuousOn_const.sub h1).smul hinv).add (h1.smul continuousOn_const)
      exact hφ.comp hline fun p hp ↦
        lineMap_mem hs₀ (whiskerInv_mem φ hφ hinj _ hp) p.1
    refine hGc.congr fun p hp ↦ ?_
    by_cases hpD : (p.2 : X) ∈ D
    · have hpe : (p.2 : X) = φ s₀ := hDK ⟨hpD, hp⟩
      simp only [whiskerDeform, if_pos hpD, G, hpe, whiskerInv_φ φ hφ hinj hs₀,
        AffineMap.lineMap_same_apply]
    · simp only [whiskerDeform, if_neg hpD, G]

include hD hC hDK hs₀D in
/-- **Attaching a disk along a single point does not change the homotopy type.** If
`C = D ∪ φ(closedBall)`, where `φ` is continuous and injective on the closed ball and the image
meets the closed set `D` only in the point `φ s₀`, then the inclusion `D → C` is a homotopy
equivalence. -/
noncomputable def homotopyEquivOfWhisker : ContinuousMap.HomotopyEquiv D C :=
  ContinuousMap.HomotopyEquiv.ofWeakDeformationRetraction (hC ▸ subset_union_left)
    (whiskerDeform φ hφ hinj (s₀ := s₀) D C) (continuous_whiskerDeform φ hφ hinj hs₀ hD hC hDK hs₀D)
    (fun p ↦ by
      by_cases hpD : (p.2 : X) ∈ D
      · simp only [whiskerDeform, if_pos hpD]; exact p.2.2
      · simp only [whiskerDeform, if_neg hpD]
        have hpK : (p.2 : X) ∈ φ '' closedBall 0 1 := (hC.le p.2.2).resolve_left hpD
        refine hC.ge (.inr ?_)
        exact ⟨_, lineMap_mem hs₀ (whiskerInv_mem φ hφ hinj _ hpK) p.1, rfl⟩)
    (fun x ↦ by
      by_cases hxD : (x : X) ∈ D
      · simp only [whiskerDeform, if_pos hxD]
      · simp only [whiskerDeform, if_neg hxD]
        have hxK : (x : X) ∈ φ '' closedBall 0 1 := (hC.le x.2).resolve_left hxD
        simp only [Set.Icc.coe_zero, AffineMap.lineMap_apply_zero]
        exact φ_whiskerInv φ hφ hinj _ hxK)
    (fun x ↦ by
      by_cases hxD : (x : X) ∈ D
      · simp only [whiskerDeform, if_pos hxD]; exact hxD
      · simp only [whiskerDeform, if_neg hxD, Set.Icc.coe_one, AffineMap.lineMap_apply_one]
        exact hs₀D)
    (fun t x hx ↦ by simp only [whiskerDeform, if_pos hx]; exact hx)

include hD hC hDK hs₀D in
@[simp]
theorem homotopyEquivOfWhisker_apply (d : D) :
    homotopyEquivOfWhisker φ hφ hinj hs₀ hD hC hDK hs₀D d =
      ContinuousMap.inclusion (hC ▸ subset_union_left) d :=
  rfl

include hD hC hDK hs₀D in
/-- **The inclusion of `D` into `D ∪ φ(closedBall)` is bijective on fundamental groups.** -/
theorem fundamentalGroup_map_inclusion_bijective_of_whisker (d : D) :
    Function.Bijective (FundamentalGroup.map
      (ContinuousMap.inclusion (hC ▸ subset_union_left : D ⊆ C)) d) :=
  (homotopyEquivOfWhisker φ hφ hinj hs₀ hD hC hDK hs₀D).fundamentalGroup_map_bijective d

end Topology
