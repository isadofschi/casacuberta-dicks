/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# A `k[G]`-module as a representation on itself

API for Mathlib's `Representation.ofModule' M`, the representation of `G` on a `k[G]`-module `M`
(with a compatible `k`-module structure) in which `g` acts by `single g 1`:
* `Representation.ofModule'_apply`: `g` acts by `of k G g`;
* `Representation.asAlgebraHom_ofModule'`: `r : k[G]` acts by `r •`;
* `Representation.ofModule'AsModuleEquiv`: the module of `ofModule' M` is `M`, as `k[G]`-modules.
-/

namespace Representation

variable {k G : Type*} [CommSemiring k] [Monoid G] (M : Type*) [AddCommMonoid M] [Module k M]
  [Module (MonoidAlgebra k G) M] [IsScalarTower k (MonoidAlgebra k G) M]

lemma ofModule'_apply (g : G) (x : M) :
    ofModule' (k := k) (G := G) M g x = MonoidAlgebra.of k G g • x := rfl

/-- `asAlgebraHom (ofModule' M) r` is the action of `r`. -/
lemma asAlgebraHom_ofModule' (r : MonoidAlgebra k G) (x : M) :
    (ofModule' (k := k) (G := G) M).asAlgebraHom r x = r • x := by
  induction r using MonoidAlgebra.induction_linear with
  | zero => simp
  | add r s hr hs => rw [map_add, LinearMap.add_apply, hr, hs, add_smul]
  | single g c =>
    rw [asAlgebraHom_single, LinearMap.smul_apply, ofModule'_apply, ← smul_assoc,
      MonoidAlgebra.of_apply, MonoidAlgebra.smul_single', mul_one]

/-- The module of `ofModule' M` is `M`. -/
noncomputable def ofModule'AsModuleEquiv :
    (ofModule' (k := k) (G := G) M).asModule ≃ₗ[MonoidAlgebra k G] M where
  toFun x := (ofModule' (k := k) (G := G) M).asModuleEquiv x
  invFun m := (ofModule' (k := k) (G := G) M).asModuleEquiv.symm m
  map_add' x y := map_add _ x y
  map_smul' r x := by
    rw [asModuleEquiv_map_smul, asAlgebraHom_ofModule']
    rfl
  left_inv x := (ofModule' (k := k) (G := G) M).asModuleEquiv.symm_apply_apply x
  right_inv m := (ofModule' (k := k) (G := G) M).asModuleEquiv.apply_symm_apply m

end Representation
