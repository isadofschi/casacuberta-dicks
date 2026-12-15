/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.ClassicalGroups.Orthogonal.Eichler

/-!
# Two opposite root groups generate the elementary orthogonal group

Let `Q` be a quadratic form with nondegenerate polar form and `e, f` a hyperbolic pair
(`Q e = Q f = 0`, `B(e,f) = 1`). Eichler transformations `E(u,w)` (`u` singular, `w ⊥ u`) are from
AxiomMath/CFSG (`CFSG.ClassicalGroups.Orthogonal.eichler`); `rootGroup Q u = {E(u,w)}` and
`elementaryGroup Q = ⟨E(u,w)⟩`.

**Theorem** (`elementaryGroup_le_rootGroup_sup_rootGroup`, any characteristic):
`elementaryGroup Q ≤ rootGroup Q e ⊔ rootGroup Q f`.

Proof. Put `Y = R_e ⊔ R_f`. Since `h E(x, z) h⁻¹ = E(hx, hz)` for `h` orthogonal, it suffices that
every singular `u ≠ 0` is, up to a nonzero scalar, the image of `e` or `f` under some element of
`Y`. If `B(u,e) ≠ 0`, some `E(e,w)` sends `f` to a multiple of `u`
(`exists_eichler_apply_eq_smul'`); symmetrically if `B(u,f) ≠ 0`. If `u ⊥ e, f`, pick `y` with
`B(u,y) ≠ 0` (nondegeneracy), project it to `w ⊥ e, f`; then `E(e,w) u = u - B(u,y) e` is not
orthogonal to `f`, which reduces to the previous case.

AxiomMath proves the analogous statement only in characteristic `2` and with an anisotropic
vector (`OmegaSiegel.elementaryGroup_le_rootGroup_sup`); the argument above needs neither.
-/

open QuadraticMap CFSG.ClassicalGroups.Orthogonal

namespace CDCompact.Orthogonal

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] {Q : QuadraticForm K V}

/-- A root group `R_a` moves `b` (with `B(a,b) = 1`) to a multiple of any singular `x` with
`B(x,a) ≠ 0`. -/
theorem exists_eichler_apply_eq_smul' {a b x : V} (ha : Q a = 0) (hb : Q b = 0)
    (hab : polar Q a b = 1) (hx : Q x = 0) (hxa : polar Q x a ≠ 0) :
    ∃ (w : V) (μ : K), polar Q a w = 0 ∧ μ ≠ 0 ∧ eichler Q a w b = μ • x := by
  have hy : polar Q a ((polar Q x a)⁻¹ • x) = 1 := by
    rw [polar_smul_right_eq, polar_comm Q a x, inv_mul_cancel₀ hxa]
  have hQy : Q ((polar Q x a)⁻¹ • x) = Q b := by
    rw [map_smul_eq_sq, hx, hb, mul_zero]
  have key := eichler_apply_eq_of_polar_eq ha hQy.symm hab hy one_ne_zero
  refine ⟨_, _, ?_, inv_ne_zero hxa, key⟩
  rw [polar_smul_right_eq, polar_sub_right, hy, hab, sub_self, mul_zero]

/-- If `g ∈ H` is orthogonal, `g x = μ u` with `μ ≠ 0`, and `R_x ≤ H`, then `E(u, w) ∈ H`. -/
theorem eichler_mem_of_apply_eq_smul {H : Subgroup (V ≃ₗ[K] V)} {g : V ≃ₗ[K] V} {x u w : V}
    {μ : K} (hg : g ∈ H) (hgO : g ∈ TauCeti.QuadraticMap.orthogonalGroup Q)
    (hRx : rootGroup Q x ≤ H) (hμ : μ ≠ 0) (hgx : g x = μ • u) (hw : polar Q u w = 0) :
    eichler Q u w ∈ H := by
  have hgz : g (g⁻¹ (μ⁻¹ • w)) = μ⁻¹ • w := LinearEquiv.apply_inv_apply' g _
  have hxz : polar Q x (g⁻¹ (μ⁻¹ • w)) = 0 := by
    rw [← polar_map_of_mem hgO, hgx, hgz, polar_smul_left_eq, polar_smul_right_eq, hw]
    ring
  have hconj : eichler Q u w = g * eichler Q x (g⁻¹ (μ⁻¹ • w)) * g⁻¹ := by
    rw [eichler_conj hgO, hgx, hgz, eichler_smul_left, smul_smul, mul_inv_cancel₀ hμ, one_smul]
  rw [hconj]
  exact H.mul_mem (H.mul_mem hg (hRx (eichler_mem_rootGroup hxz))) (H.inv_mem hg)

/-- **Two opposite root groups generate the elementary group** (any characteristic). -/
theorem elementaryGroup_le_rootGroup_sup_rootGroup
    (hnd : ∀ x : V, (∀ y, polar Q x y = 0) → x = 0) {e f : V} (he : Q e = 0) (hf : Q f = 0)
    (hef : polar Q e f = 1) :
    elementaryGroup Q ≤ rootGroup Q e ⊔ rootGroup Q f := by
  set Y := rootGroup Q e ⊔ rootGroup Q f with hY
  have hYO : Y ≤ TauCeti.QuadraticMap.orthogonalGroup Q :=
    sup_le ((rootGroup_le_elementaryGroup Q e).trans (elementaryGroup_le_orthogonalGroup Q))
      ((rootGroup_le_elementaryGroup Q f).trans (elementaryGroup_le_orthogonalGroup Q))
  have hfe : polar Q f e = 1 := (polar_comm Q f e).trans hef
  have orb1 : ∀ u, Q u = 0 → (polar Q u e ≠ 0 ∨ polar Q u f ≠ 0) →
      ∃ (x : V) (g : V ≃ₗ[K] V) (μ : K), rootGroup Q x ≤ Y ∧ g ∈ Y ∧ μ ≠ 0 ∧ g x = μ • u := by
    intro u hu h
    by_cases hue : polar Q u e = 0
    · have huf : polar Q u f ≠ 0 := h.resolve_left (not_not.mpr hue)
      obtain ⟨w, μ, hw, hμ, hwu⟩ := exists_eichler_apply_eq_smul' hf he hfe hu huf
      exact ⟨e, eichler Q f w, μ, le_sup_left,
        Subgroup.mem_sup_right (eichler_mem_rootGroup hw), hμ, hwu⟩
    · obtain ⟨w, μ, hw, hμ, hwu⟩ := exists_eichler_apply_eq_smul' he hf hef hu hue
      exact ⟨f, eichler Q e w, μ, le_sup_right,
        Subgroup.mem_sup_left (eichler_mem_rootGroup hw), hμ, hwu⟩
  have orb : ∀ u, Q u = 0 → u ≠ 0 →
      ∃ (x : V) (g : V ≃ₗ[K] V) (μ : K), rootGroup Q x ≤ Y ∧ g ∈ Y ∧ μ ≠ 0 ∧ g x = μ • u := by
    intro u hu hu0
    by_cases h : polar Q u e ≠ 0 ∨ polar Q u f ≠ 0
    · exact orb1 u hu h
    push Not at h
    obtain ⟨hue, huf⟩ := h
    obtain ⟨y, hy⟩ : ∃ y, polar Q u y ≠ 0 := by
      by_contra! hy
      exact hu0 (hnd u hy)
    set w := y - polar Q y f • e - polar Q y e • f with hw
    have hew : polar Q e w = 0 := by
      rw [hw, polar_sub_right, polar_sub_right, polar_smul_right_eq, polar_smul_right_eq,
        polar_self_eq_zero he, hef, polar_comm Q e y]
      ring
    have huw : polar Q u w = polar Q u y := by
      rw [hw, polar_sub_right, polar_sub_right, polar_smul_right_eq, polar_smul_right_eq, hue, huf]
      ring
    have hu1 : eichler Q e w u = u - polar Q u y • e := by
      rw [eichler_apply he hew, hue, huw]
      simp
    have hQu1 : Q (eichler Q e w u) = 0 := by
      rw [map_of_mem (eichler_mem_orthogonalGroup Q e w), hu]
    have hu1f : polar Q (eichler Q e w u) f ≠ 0 := by
      rw [hu1, polar_sub_left, polar_smul_left_eq, huf, hef]
      simpa using hy
    obtain ⟨x, g, μ, hRx, hg, hμ, hgx⟩ := orb1 _ hQu1 (Or.inr hu1f)
    refine ⟨x, (eichler Q e w)⁻¹ * g, μ, hRx,
      Y.mul_mem (Y.inv_mem (Subgroup.mem_sup_left (eichler_mem_rootGroup hew))) hg, hμ, ?_⟩
    rw [mul_apply_eq_comp, hgx, map_smul, LinearEquiv.inv_apply_apply']
  refine elementaryGroup_le_of_eichler_mem fun u w hu hw => ?_
  by_cases hu0 : u = 0
  · rw [hu0, eichler_zero_left]
    exact Y.one_mem
  obtain ⟨x, g, μ, hRx, hg, hμ, hgx⟩ := orb u hu hu0
  exact eichler_mem_of_apply_eq_smul hg (hYO hg) hRx hμ hgx hw

end CDCompact.Orthogonal
