/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Splitting exact sequences of abelian groups with torsion-free target

`AddMonoidHom.exists_leftInverse_of_exact`: if `0 → M → N → P` is exact with `P` finitely
generated and torsion free, then `M → N` has a left inverse: `N/M` embeds in `P`, so it is free
(a finitely generated torsion-free module over the PID `ℤ`), and the quotient map splits.
-/

namespace AddMonoidHom

/-- An injection `f : M → N` of abelian groups whose image is the kernel of a map to a finitely
generated torsion-free group has a left inverse. -/
theorem exists_leftInverse_of_exact {M N P : Type} [AddCommGroup M] [AddCommGroup N]
    [AddCommGroup P] [Module.Finite ℤ P] [Module.IsTorsionFree ℤ P]
    (f : M →+ N) (g : N →+ P) (hf : Function.Injective f)
    (hex : ∀ x, g x = 0 ↔ x ∈ f.range) :
    ∃ r : N →+ M, r.comp f = AddMonoidHom.id M := by
  let F : M →ₗ[ℤ] N := f.toIntLinearMap
  let Gm : N →ₗ[ℤ] P := g.toIntLinearMap
  have hex' : LinearMap.ker Gm = LinearMap.range F := by
    ext x
    simp only [LinearMap.mem_ker, LinearMap.mem_range, Gm, F, AddMonoidHom.coe_toIntLinearMap]
    rw [hex]; rfl
  have e : (N ⧸ LinearMap.range F) ≃ₗ[ℤ] LinearMap.range Gm :=
    (Submodule.quotEquivOfEq _ _ hex'.symm).trans Gm.quotKerEquivRange
  have : Module.Finite ℤ (LinearMap.range Gm) := inferInstance
  have : Module.Free ℤ (LinearMap.range Gm) := inferInstance
  have : Module.Free ℤ (N ⧸ LinearMap.range F) := Module.Free.of_equiv e.symm
  obtain ⟨s, hs⟩ := Module.projective_lifting_property (LinearMap.range F).mkQ
    (LinearMap.id : (N ⧸ LinearMap.range F) →ₗ[ℤ] _) (Submodule.mkQ_surjective _)
  let π : N →ₗ[ℤ] N := LinearMap.id - s.comp (LinearMap.range F).mkQ
  have hmk : ∀ x, (LinearMap.range F).mkQ (π x) = 0 := by
    intro x
    have := LinearMap.congr_fun hs ((LinearMap.range F).mkQ x)
    simp only [π, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, map_sub] at this ⊢
    rw [this]; simp
  have hπ : ∀ x, π x ∈ LinearMap.range F := fun x => (Submodule.Quotient.mk_eq_zero _).1 (hmk x)
  let r' : N →ₗ[ℤ] M := (LinearEquiv.ofInjective F hf).symm.toLinearMap.comp
    (π.codRestrict (LinearMap.range F) hπ)
  refine ⟨r'.toAddMonoidHom, AddMonoidHom.ext fun z => ?_⟩
  have hz : (π.codRestrict (LinearMap.range F) hπ) (F z) = LinearEquiv.ofInjective F hf z := by
    apply Subtype.ext
    have : (LinearMap.range F).mkQ (F z) = 0 := (Submodule.Quotient.mk_eq_zero _).2 ⟨z, rfl⟩
    simp [π, this]
    rfl
  show r' (F z) = z
  simp only [r', LinearMap.comp_apply, hz]
  simp

end AddMonoidHom
