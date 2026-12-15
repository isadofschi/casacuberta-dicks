/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RingTheory.ReducedNorm.MatrixAlgebra

/-!
# The reduced norm of a finite product of central simple algebras

A semisimple algebra is (Wedderburn) a finite product `∏ i, A i` of central simple algebras
`A i` over their centers `K i`. Its reduced norm takes values in the center `∏ i, K i`, and is
computed componentwise (`Pi.reducedNorm`). We work with the product presentation directly: a
semisimple algebra comes with a decomposition, and invariance under algebra isomorphisms of each
factor is `Algebra.reducedNorm_algEquiv`.

* `Pi.reducedNorm : (Π i, A i) →* Π i, K i`;
* `Pi.centerRingHom : (Π i, K i) →+* Π i, A i`, with `Pi.center_eq_range_centerRingHom` (it is
  the center) and `Pi.reducedNorm_centerRingHom` (`nr(c) = (cᵢ ^ dᵢ)ᵢ`);
* `Pi.isUnit_iff_isUnit_reducedNorm`;
* `Pi.reducedNorm_baseChange`: componentwise base change along field extensions `K i → L i`;
* `Pi.reducedNorm_diagonal_update_one`, `Pi.reducedNorm_one_add_single`: the `M_r` facts, for
  `M_r(∏ A i) = ∏ M_r(A i)` read componentwise.
-/

open TensorProduct

namespace Pi

variable {ι : Type*} {K : ι → Type*} [∀ i, Field (K i)] {A : ι → Type*} [∀ i, Ring (A i)]
  [∀ i, Algebra (K i) (A i)] [∀ i, FiniteDimensional (K i) (A i)]
  [∀ i, Algebra.IsCentral (K i) (A i)] [∀ i, IsSimpleRing (A i)]

variable (K A) in
/-- **The reduced norm of a product** of central simple algebras, with values in the center
`Π i, K i`. -/
noncomputable def reducedNorm : (Π i, A i) →* Π i, K i :=
  MonoidHom.pi fun i => (Algebra.reducedNorm (K i) (A i)).comp (Pi.evalMonoidHom A i)

@[simp]
theorem reducedNorm_apply (a : Π i, A i) (i : ι) :
    reducedNorm K A a i = Algebra.reducedNorm (K i) (A i) (a i) := rfl

variable (K A) in
/-- The inclusion of the center `Π i, K i ↪ Π i, A i`. -/
def centerRingHom : (Π i, K i) →+* Π i, A i :=
  RingHom.pi fun i => (algebraMap (K i) (A i)).comp (Pi.evalRingHom K i)

omit [∀ i, FiniteDimensional (K i) (A i)] [∀ i, Algebra.IsCentral (K i) (A i)]
  [∀ i, IsSimpleRing (A i)] in
@[simp]
theorem centerRingHom_apply (c : Π i, K i) (i : ι) :
    centerRingHom K A c i = algebraMap (K i) (A i) (c i) := rfl

omit [∀ i, FiniteDimensional (K i) (A i)] [∀ i, IsSimpleRing (A i)] in
/-- `Π i, K i` is exactly the center of `Π i, A i`. -/
theorem center_eq_range_centerRingHom :
    Set.center (Π i, A i) = Set.range (centerRingHom K A) := by
  rw [Set.center_pi]
  ext x
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_range]
  constructor
  · intro h
    choose c hc using fun i => (Algebra.IsCentral.mem_center_iff (K := K i)).1 (h i)
    exact ⟨c, funext fun i => (hc i).symm⟩
  · rintro ⟨c, rfl⟩ i
    exact (Algebra.IsCentral.mem_center_iff (K := K i)).2 ⟨c i, rfl⟩

theorem reducedNorm_centerRingHom (c : Π i, K i) :
    reducedNorm K A (centerRingHom K A c) = fun i => c i ^ TauCeti.Algebra.deg (K i) (A i) :=
  funext fun i => Algebra.reducedNorm_algebraMap (c i)

theorem isUnit_iff_isUnit_reducedNorm {a : Π i, A i} :
    IsUnit a ↔ IsUnit (reducedNorm K A a) := by
  simp only [Pi.isUnit_iff, reducedNorm_apply, Algebra.isUnit_reducedNorm_iff]

/-- Componentwise base change along field extensions `K i → L i` (e.g. completions). -/
theorem reducedNorm_baseChange (L : ι → Type*) [∀ i, Field (L i)] [∀ i, Algebra (K i) (L i)]
    (a : Π i, A i) :
    reducedNorm L (fun i => L i ⊗[K i] A i) (fun i => 1 ⊗ₜ a i) =
      fun i => algebraMap (K i) (L i) (reducedNorm K A a i) :=
  funext fun i => Algebra.reducedNorm_baseChange (L i) (a i)

/-- `nr(diag(1, …, a, …, 1)) = nr(a)` in each factor `M_r(A i)`. -/
theorem reducedNorm_diagonal_update_one {r : ℕ} [NeZero r] (j : Fin r) (a : Π i, A i) :
    reducedNorm K (fun i => Matrix (Fin r) (Fin r) (A i))
      (fun i => Matrix.diagonal (Function.update 1 j (a i))) = reducedNorm K A a :=
  funext fun i => Matrix.reducedNorm_diagonal_update_one j (a i)

/-- Elementary matrices have reduced norm `1` in each factor `M_r(A i)`. -/
theorem reducedNorm_one_add_single {r : ℕ} [NeZero r] {j k : Fin r} (hjk : j ≠ k)
    (c : Π i, A i) :
    reducedNorm K (fun i => Matrix (Fin r) (Fin r) (A i))
      (fun i => 1 + Matrix.single j k (c i)) = 1 :=
  funext fun i => Matrix.reducedNorm_one_add_single hjk (c i)

end Pi
