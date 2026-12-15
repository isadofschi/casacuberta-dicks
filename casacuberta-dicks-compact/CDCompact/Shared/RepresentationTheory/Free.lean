/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.RepresentationTheory.Basic

/-!
# The free representation and the `k[G]`-action

On the free representation `Representation.free k G ι` on `ι →₀ k[G]`, a group element `g` acts
by left multiplication with `of k G g` (`Representation.free_apply_eq_smul`).
-/

namespace Representation

variable {k G : Type*} [CommSemiring k] [Group G]

lemma free_apply_eq_smul {ι : Type*} (g : G) (f : ι →₀ MonoidAlgebra k G) :
    Representation.free k G ι g f = MonoidAlgebra.of k G g • f := by
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f₁ f₂ h₁ h₂ => rw [map_add, h₁, h₂, smul_add]
  | single i r =>
    rw [Representation.finsupp_single, Finsupp.smul_single, smul_eq_mul]
    congr 1
    induction r using MonoidAlgebra.induction_linear with
    | zero => simp
    | add r s hr hs => rw [map_add, hr, hs, mul_add]
    | single h n => simp [MonoidAlgebra.single_mul_single]

end Representation
