/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.RingTheory.Ideal.Int
import TauCeti.RepresentationTheory.Homological.TateCohomology.Projective.Basic

/-!
# Quotients of projective `ℤ[G]`-lattices

Let `G` be a finite group. In a short exact sequence `0 → P₁ → P₀ → M → 0` of `ℤ[G]`-modules with
`P₀, P₁` projective and `M` free over `ℤ`, the quotient `M` is `ℤ[G]`-projective
(`Representation.projective_of_exact_lattice`). No finiteness is needed.

The proof reads this off from TauCeti's Tate cohomology:
* `M` has projective dimension `≤ 1`, so it is cohomologically trivial
  (`Rep.isZero_res_of_exact`);
* a cohomologically trivial `ℤ`-free module is projective (Nakayama–Rim, lattice form,
  `Rep.projective_of_isZero_res`).
-/

open CategoryTheory

namespace Representation

variable {G : Type} [Group G] [Finite G]

/-- **Quotients of projective lattices.** If `0 → P₁ → P₀ → M → 0` is exact, `P₀, P₁` are
projective `ℤ[G]`-modules and `M` is free over `ℤ`, then `M` is a projective `ℤ[G]`-module. -/
theorem projective_of_exact_lattice {M P₀ P₁ : Type} [AddCommGroup M]
    [Module (MonoidAlgebra ℤ G) M]
    [AddCommGroup P₀] [Module (MonoidAlgebra ℤ G) P₀] [Module.Projective (MonoidAlgebra ℤ G) P₀]
    [AddCommGroup P₁] [Module (MonoidAlgebra ℤ G) P₁] [Module.Projective (MonoidAlgebra ℤ G) P₁]
    (hM : Module.Free ℤ M)
    {d : P₁ →ₗ[MonoidAlgebra ℤ G] P₀} {q : P₀ →ₗ[MonoidAlgebra ℤ G] M}
    (hd : Function.Injective d) (hdq : Function.Exact d q) (hq : Function.Surjective q) :
    Module.Projective (MonoidAlgebra ℤ G) M := by
  let A : Rep ℤ G := Rep.ofModuleMonoidAlgebra.obj (ModuleCat.of (MonoidAlgebra ℤ G) M)
  -- `A.ρ.asModule ≅ M` as `ℤ[G]`-modules
  let e : A.ρ.asModule ≃ₗ[MonoidAlgebra ℤ G] M :=
    (Rep.equivalenceModuleMonoidAlgebra.counitIso.app
      (ModuleCat.of (MonoidAlgebra ℤ G) M)).toLinearEquiv
  -- the underlying `ℤ`-module of `A` is `ℤ`-projective
  have hfree : Module.Free ℤ A.V :=
    Module.Free.of_equiv (AddEquiv.toIntLinearEquiv
      (RestrictScalars.addEquiv ℤ (MonoidAlgebra ℤ G) M).symm)
  have : Module.Projective ℤ A.V := Module.Projective.of_free
  let q' : P₀ →ₗ[MonoidAlgebra ℤ G] A.ρ.asModule := e.symm.toLinearMap ∘ₗ q
  have hdq' : Function.Exact d q' := fun y => by
    change e.symm (q y) = 0 ↔ _
    rw [LinearEquiv.map_eq_zero_iff]
    exact hdq y
  have hq' : Function.Surjective q' := e.symm.surjective.comp hq
  have hA := Rep.projective_of_isZero_res (k := ℤ)
    (fun p hp => Or.inr (haveI := Fact.mk hp; Int.ideal_span_isMaximal_of_prime p)) A
    (fun S _ n => Rep.isZero_res_of_exact A hd hdq' hq' S n)
  exact Module.Projective.of_equiv e

end Representation
