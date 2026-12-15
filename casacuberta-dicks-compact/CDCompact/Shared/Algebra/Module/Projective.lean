/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.LinearAlgebra.Exact

/-!
# Surjections onto projective modules

* `LinearMap.nonempty_linearEquiv_ker_prod_of_surjective`: a surjection `f : M → N` onto a
  projective module splits, `M ≃ ker f × N` (`Function.Exact.exists_linearEquiv_prod_of_projective`
  applied to `0 → ker f → M → N → 0`).
* `Module.Projective.of_ker_of_surjective`: if moreover `ker f` is projective, so is `M`.
-/

variable {R M N : Type*} [Ring R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [Module.Projective R N]

/-- **A surjection onto a projective module splits**: `M ≃ ker f × N`. -/
theorem LinearMap.nonempty_linearEquiv_ker_prod_of_surjective (f : M →ₗ[R] N)
    (hf : Function.Surjective f) : Nonempty (M ≃ₗ[R] LinearMap.ker f × N) := by
  obtain ⟨e, -⟩ := Function.Exact.exists_linearEquiv_prod_of_projective
    f.exact_subtype_ker_map (LinearMap.ker f).injective_subtype hf
  exact ⟨e⟩

/-- **An extension of projective modules is projective.** -/
theorem Module.Projective.of_ker_of_surjective (f : M →ₗ[R] N) (hf : Function.Surjective f)
    [Module.Projective R (LinearMap.ker f)] : Module.Projective R M :=
  .of_equiv (f.nonempty_linearEquiv_ker_prod_of_surjective hf).some.symm
