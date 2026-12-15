/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.A4

/-!
# `C_{PGL₂(q)}(PSL₂(q)) = 1`, `q` odd

* `PGLTwo.centralizer_pslRange`: for `q` odd, `C_{PGL₂(q)}(L) = 1`, `L = ι(PSL₂(q))`. A
  centralizing `x` commutes with every conjugate `g u g⁻¹ ∈ L` of `u : z ↦ z + 1 = (z ↦ z + 1/2)²`
  (a square, so in `L` of index `2`), whose only fixed point is `g ∞`; so `x` fixes every point,
  in particular `∞, 0, 1`, and `x = 1` (`PGLTwo.eq_one_of_fix_three`).
* `PGLTwo.exists_psl_of_pgl`: transport of `L` along `K ≃* PGL₂(q)`.

(Self-contained; the case `U₃(q)`, `q ≥ 7` odd, goes through [OS02, Prop. E.1].)
-/


open Matrix MulAction OnePoint
open scoped MatrixGroups

noncomputable section

namespace PGLTwo

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- `u = (z ↦ z + 1)` lies in `L` (it is the square of `z ↦ z + 1/2`). -/
theorem aff_one_one_mem_pslRange (h2 : ringChar F ≠ 2) : aff 1 1 ∈ pslRange F := by
  have h2' : (2 : F) ≠ 0 := Ring.two_ne_zero h2
  have h := Subgroup.mul_self_mem_of_index_two (index_pslRange h2) (aff 1 (2 : F)⁻¹)
  rwa [aff_mul, one_mul, Units.val_one, one_mul, ← two_mul, mul_inv_cancel₀ h2'] at h

omit [Fintype F] in
/-- The only fixed point of `z ↦ z + 1` is `∞`. -/
theorem eq_infty_of_aff_one_one_smul {c : OnePoint F} (h : (aff 1 1 : PGL(2, F)) • c = c) :
    c = ∞ := by
  induction c using OnePoint.rec with
  | infty => rfl
  | coe z =>
    exfalso
    rw [aff_smul_coe] at h
    have h' := OnePoint.coe_injective h
    simp only [Units.val_one, one_mul, add_eq_left] at h'
    exact one_ne_zero h'

/-- **`C_{PGL₂(q)}(PSL₂(q)) = 1`**, `q` odd ([Hu, II.8]). -/
theorem centralizer_pslRange (h2 : ringChar F ≠ 2) :
    Subgroup.centralizer (pslRange F : Set PGL(2, F)) = ⊥ := by
  have hn := Subgroup.normal_of_index_eq_two (index_pslRange h2)
  have hu := aff_one_one_mem_pslRange h2
  rw [eq_bot_iff]
  intro x hx
  rw [Subgroup.mem_centralizer_iff] at hx
  have key : ∀ g : PGL(2, F), x • (g • (∞ : OnePoint F)) = g • ∞ := by
    intro g
    have hv : g * aff 1 1 * g⁻¹ ∈ pslRange F := hn.conj_mem _ hu g
    have hvx := hx _ hv
    have hfix : (g * aff 1 1 * g⁻¹) • (g • (∞ : OnePoint F)) = g • ∞ := by
      rw [mul_smul, mul_smul, inv_smul_smul, aff_smul_infty]
    have h1 : (g * aff 1 1 * g⁻¹) • (x • (g • (∞ : OnePoint F))) = x • (g • ∞) := by
      rw [← mul_smul, hvx, mul_smul, hfix]
    rw [mul_smul, mul_smul, ← eq_inv_smul_iff] at h1
    have h3 := eq_infty_of_aff_one_one_smul h1
    rw [inv_smul_eq_iff] at h3
    exact h3
  obtain ⟨g0, hg0⟩ := exists_smul_infty (((0 : F) : OnePoint F))
  obtain ⟨g1, hg1⟩ := exists_smul_infty (((1 : F) : OnePoint F))
  have hinf := key 1
  rw [one_smul] at hinf
  have h0 := key g0
  rw [hg0] at h0
  have h1 := key g1
  rw [hg1] at h1
  refine Subgroup.mem_bot.mpr (eq_one_of_fix_three (infty_ne_coe 0) (infty_ne_coe 1)
    (fun h => zero_ne_one (OnePoint.coe_injective h)) hinf h0 h1)

end PGLTwo

namespace PGLTwo

/-- A group `K ≅ PGL₂(F)`, `F` of odd characteristic, contains `PSL₂(F)` as a proper normal
subgroup with trivial centralizer. -/
theorem exists_psl_of_pgl {K : Type*} [Group K] {F : Type} [Field F] [Fintype F] [DecidableEq F]
    (h2 : ringChar F ≠ 2) (e : K ≃* PGL(2, F)) :
    ∃ L : Subgroup K, L.Normal ∧ L ≠ ⊤ ∧ Subgroup.centralizer (L : Set K) = ⊥ ∧
      Nonempty (L ≃* PSL(2, F)) := by
  have hn := Subgroup.normal_of_index_eq_two (PGLTwo.index_pslRange h2)
  let L : Subgroup K := (PGLTwo.pslRange F).comap (e : K →* PGL(2, F))
  have hmem : ∀ y ∈ PGLTwo.pslRange F, e.symm y ∈ L := fun y hy => by
    show e (e.symm y) ∈ PGLTwo.pslRange F
    rwa [MulEquiv.apply_symm_apply]
  refine ⟨L, hn.comap _, fun hL => ?_, ?_, ?_⟩
  · have htop : PGLTwo.pslRange F = ⊤ := by
      rw [eq_top_iff]
      intro y _
      have : e.symm y ∈ L := hL ▸ Subgroup.mem_top _
      have h' : e (e.symm y) ∈ PGLTwo.pslRange F := this
      rwa [MulEquiv.apply_symm_apply] at h'
    have := PGLTwo.index_pslRange h2
    rw [htop, Subgroup.index_top] at this
    omega
  · rw [eq_bot_iff]
    intro x hx
    rw [Subgroup.mem_centralizer_iff] at hx
    have hc : e x ∈ Subgroup.centralizer (PGLTwo.pslRange F : Set PGL(2, F)) := by
      rw [Subgroup.mem_centralizer_iff]
      intro h hh
      have := congrArg e (hx _ (hmem h hh))
      rwa [map_mul, map_mul, MulEquiv.apply_symm_apply] at this
    rw [PGLTwo.centralizer_pslRange h2, Subgroup.mem_bot, MulEquiv.map_eq_one_iff] at hc
    exact Subgroup.mem_bot.mpr hc
  · have hmap : L.map (e : K →* PGL(2, F)) = PGLTwo.pslRange F :=
      Subgroup.map_comap_eq_self_of_surjective e.surjective _
    exact ⟨((e.subgroupMap L).trans (MulEquiv.subgroupCongr hmap)).trans
      (MonoidHom.ofInjective CFSG.Glauberman.Dickson.h826_pslToPGL_injective).symm⟩

end PGLTwo
