/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.RepresentationTheory.OfModule
import TauCeti.RepresentationTheory.BaseChange

/-!
# Base change of `ℤ[G]`-modules as representations

For a `ℤ[G]`-module `M`, `Representation.ofModule' M` is the representation of `G` on `M`; its
base change to a commutative ring `A` is a representation over `A`.
* `Representation.Equiv.ofModule'`: a `ℤ[G]`-linear equivalence is an equivalence of the
  associated representations.
* `Representation.baseChangeOfModule'ProdEquiv`: base change commutes with binary products.
* `TauCeti.baseChangeOfMulActionEquiv_single_mul`: `A ⊗ ℤ[G] ≅ A[G]` is compatible with left
  multiplication by a group element.
* `Representation.baseChangeOfModule'PiEquiv`: the base change of `ℤ[G]ⁿ` is `A[G]ⁿ`.
-/

open scoped MonoidAlgebra TensorProduct

variable {G : Type*} [Group G] (A : Type*) [CommRing A] {M N : Type*} [AddCommGroup M]
  [Module (MonoidAlgebra ℤ G) M] [AddCommGroup N] [Module (MonoidAlgebra ℤ G) N]

namespace Representation

variable {A} in
/-- A `ℤ[G]`-linear equivalence is an equivalence of the associated representations. -/
noncomputable def Equiv.ofModule' (e : M ≃ₗ[MonoidAlgebra ℤ G] N) :
    (Representation.ofModule' (k := ℤ) (G := G) M).Equiv
      (Representation.ofModule' (k := ℤ) (G := G) N) :=
  Representation.Equiv.mk (e.restrictScalars ℤ) fun g => by
    ext x
    simp [TauCeti.Representation.ofModule'_apply]

/-- Base change commutes with binary products, as representations. -/
noncomputable def baseChangeOfModule'ProdEquiv :
    ((Representation.ofModule' (k := ℤ) (G := G) (M × N)).baseChange A).Equiv
      (((Representation.ofModule' (k := ℤ) (G := G) M).baseChange A).prod
        ((Representation.ofModule' (k := ℤ) (G := G) N).baseChange A)) :=
  Representation.Equiv.mk (TensorProduct.prodRight ℤ A A M N) fun g => by
    refine LinearMap.ext fun t => ?_
    induction t using TensorProduct.inductionOn with
    | tmul a x => simp [TauCeti.Representation.ofModule'_apply]
    | add t₁ t₂ h₁ h₂ =>
      simp only [LinearMap.comp_apply, map_add] at h₁ h₂ ⊢
      rw [h₁, h₂]

end Representation

/-- `A ⊗ ℤ[G] ≅ A[G]` (`TauCeti.baseChangeOfMulActionEquiv`) is compatible with left
multiplication by a group element. -/
theorem TauCeti.baseChangeOfMulActionEquiv_single_mul (g : G) (a : A) (y : MonoidAlgebra ℤ G) :
    TauCeti.baseChangeOfMulActionEquiv ℤ A G G (a ⊗ₜ[ℤ] (MonoidAlgebra.single g 1 * y)) =
      MonoidAlgebra.single g 1 * TauCeti.baseChangeOfMulActionEquiv ℤ A G G (a ⊗ₜ[ℤ] y) := by
  induction y using MonoidAlgebra.induction_linear with
  | zero => simp
  | add y₁ y₂ h₁ h₂ => rw [mul_add, TensorProduct.tmul_add, map_add, h₁, TensorProduct.tmul_add,
      map_add, mul_add, h₂]
  | single h r =>
    rw [MonoidAlgebra.single_mul_single, TauCeti.baseChangeOfMulActionEquiv_tmul_single,
      TauCeti.baseChangeOfMulActionEquiv_tmul_single, MonoidAlgebra.single_mul_single]
    simp

namespace Representation

/-- The base change of the free module `ℤ[G]ⁿ` is `A[G]ⁿ`, as representations. -/
noncomputable def baseChangeOfModule'PiEquiv (n : ℕ) :
    ((Representation.ofModule' (k := ℤ) (G := G) (Fin n → MonoidAlgebra ℤ G)).baseChange A).Equiv
      (Representation.ofModule' (k := A) (G := G) (Fin n → MonoidAlgebra A G)) :=
  Representation.Equiv.mk
    ((TensorProduct.piRight ℤ A A (fun _ : Fin n => MonoidAlgebra ℤ G)).trans
      (LinearEquiv.piCongrRight fun _ =>
        (TauCeti.baseChangeOfMulActionEquiv ℤ A G G).toLinearEquiv)) fun g => by
    refine LinearMap.ext fun t => ?_
    induction t using TensorProduct.inductionOn with
    | tmul a x =>
      ext i
      simp [TauCeti.Representation.ofModule'_apply, TauCeti.baseChangeOfMulActionEquiv_single_mul]
    | add t₁ t₂ h₁ h₂ =>
      simp only [LinearMap.comp_apply, map_add] at h₁ h₂ ⊢
      rw [h₁, h₂]

end Representation
