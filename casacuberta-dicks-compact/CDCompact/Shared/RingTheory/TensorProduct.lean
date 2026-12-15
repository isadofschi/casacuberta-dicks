/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.RingTheory.TensorProduct.Maps
import Mathlib.RingTheory.TensorProduct.Finite

/-!
# Tensor products of algebras: commutativity and finiteness

* `Algebra.TensorProduct.mul_comm_of_mul_comm`: `A ⊗[R] D` is commutative when `A` is
  commutative and multiplication in `D` commutes.
* `Subalgebra.moduleFinite_baseChange`: if the subalgebra `Λ` is finite over `R`, its base change
  `Λ_O ⊆ O ⊗[R] B` is finite over `O`.
-/

open scoped TensorProduct

/-- `A ⊗[R] D` is commutative when `A` is commutative and multiplication in `D` commutes. -/
theorem Algebra.TensorProduct.mul_comm_of_mul_comm {R A D : Type*} [CommSemiring R]
    [CommSemiring A] [Algebra R A] [Semiring D] [Algebra R D] (h : ∀ x y : D, x * y = y * x)
    (x y : A ⊗[R] D) : x * y = y * x := by
  induction x with
  | tmul a b =>
    induction y with
    | tmul c f => simp [Algebra.TensorProduct.tmul_mul_tmul, mul_comm a c, h b f]
    | add y z hy hz => rw [mul_add, add_mul, hy, hz]
  | add x z hx hz => rw [add_mul, mul_add, hx, hz]

/-- The base change of a module-finite subalgebra is module-finite. -/
theorem Subalgebra.moduleFinite_baseChange {R : Type*} [CommRing R] {B : Type*} [Ring B]
    [Algebra R B] (O : Type*) [CommRing O] [Algebra R O] (Λ : Subalgebra R B)
    [Module.Finite R Λ] : Module.Finite O (Λ.baseChange O) :=
  Module.Finite.of_surjective
    (Algebra.TensorProduct.map (AlgHom.id O O) Λ.val).rangeRestrict.toLinearMap
    (AlgHom.rangeRestrict_surjective _)
