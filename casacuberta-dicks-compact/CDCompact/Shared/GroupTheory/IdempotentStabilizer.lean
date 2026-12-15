/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.OrderOfElement

/-!
# The stabilizer of the image of an idempotent

For an idempotent `π` of a monoid `M` (`π * π = π`) and a monoid homomorphism `f : G →* M` from a
finite group, the elements `u` with `π * f u * π = π * f u` form a subgroup of `G`. For matrices
acting on row vectors this is the stabilizer of the row space `V` of `π`: `π * u * π = π * u` says
`π * u * (1 - π) = 0`, i.e. `V * u ≤ V`. The condition is multiplicative only, so it is checked by
products of packed matrices (`LaneMatrix`), without subtraction.

Closure under products holds in any monoid:
`π u v π = (π u π) v π = π u (π v π) = π u π v = π u v`. Closure under inverses needs finiteness:
`u⁻¹ = u ^ (orderOf u - 1)`.

## Main declarations

* `CDCompact.idempotentStabilizer`: the subgroup `{u | π * f u * π = π * f u}` of a finite group.
* `CDCompact.unitsIdempotentStabilizer`: the case `G = Mˣ`, `f = Units.coeHom M`.
-/

namespace CDCompact

variable {M G : Type*} [Monoid M] [Group G] [Finite G]

/-- **The stabilizer of the image of an idempotent.** For an idempotent `π` of `M` and
`f : G →* M` from a finite group, the `u` with `π * f u * π = π * f u`. -/
def idempotentStabilizer (f : G →* M) {π : M} (hπ : IsIdempotentElem π) : Subgroup G :=
  let S : Submonoid G :=
    { carrier := {u | π * f u * π = π * f u}
      one_mem' := by
        change π * f 1 * π = π * f 1
        rw [map_one, mul_one, hπ.eq]
      mul_mem' := by
        intro u v hu hv
        change π * f u * π = π * f u at hu
        change π * f v * π = π * f v at hv
        change π * f (u * v) * π = π * f (u * v)
        rw [map_mul]
        calc π * (f u * f v) * π = π * f u * π * f v * π := by rw [hu]; simp only [mul_assoc]
          _ = π * f u * (π * f v * π) := by simp only [mul_assoc]
          _ = π * f u * (π * f v) := by rw [hv]
          _ = π * f u * π * f v := by simp only [mul_assoc]
          _ = π * (f u * f v) := by rw [hu, mul_assoc] }
  { S with
    inv_mem' := by
      intro u hu
      have h : u⁻¹ = u ^ (orderOf u - 1) := by
        rw [pow_sub u (orderOf_pos u), pow_orderOf_eq_one, pow_one, one_mul]
      rw [h]
      exact S.pow_mem hu _ }

theorem mem_idempotentStabilizer (f : G →* M) {π : M} (hπ : IsIdempotentElem π) {u : G} :
    u ∈ idempotentStabilizer f hπ ↔ π * f u * π = π * f u :=
  Iff.rfl

/-- The stabilizer of the image of an idempotent `π` in the units of `M` (`Mˣ` finite):
the `u` with `π * u * π = π * u`. -/
def unitsIdempotentStabilizer [Finite Mˣ] {π : M} (hπ : IsIdempotentElem π) : Subgroup Mˣ :=
  idempotentStabilizer (Units.coeHom M) hπ

theorem mem_unitsIdempotentStabilizer [Finite Mˣ] {π : M} (hπ : IsIdempotentElem π) {u : Mˣ} :
    u ∈ unitsIdempotentStabilizer hπ ↔ π * (u : M) * π = π * (u : M) :=
  Iff.rfl

end CDCompact
