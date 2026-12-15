/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.CategoryTheory.Grothendieck

/-!
# Morphisms of a Grothendieck construction lying over an identity

`CategoryTheory.Grothendieck.ι F c` includes the fibre `F.obj c` into `Grothendieck F`.
Mathlib records that it is faithful (`Grothendieck.faithful_ι`) but not the complementary fact
that its image on morphisms is *exactly* the morphisms whose base component is the identity.

This file supplies that missing half, `Grothendieck.exists_map_ι`.  Together with
`faithful_ι` it says that `ι F c` is fully faithful onto the morphisms over `𝟙 c`, which is what
makes a Grothendieck construction an extension of its base by its fibre.

This is stated in Mathlib's generality and is plausibly upstreamable.
-/

universe u v

namespace CategoryTheory.Grothendieck

variable {C : Type*} [Category C] {F : C ⥤ Cat}

/-- A morphism of `Grothendieck F` between two objects of the same fibre whose base component is
the identity comes from a morphism of that fibre.

This is the converse of `Grothendieck.faithful_ι`'s companion computation `ι_map`, and the
nontrivial half of "`Grothendieck F` is an extension of `C` by the fibres". -/
theorem exists_map_ι {c : C} {d d' : F.obj c} (f : (⟨c, d⟩ : Grothendieck F) ⟶ ⟨c, d'⟩)
    (hf : f.base = 𝟙 c) : ∃ p : d ⟶ d', (ι F c).map p = f := by
  obtain ⟨b, fib⟩ := f
  dsimp at hf
  subst hf
  refine ⟨eqToHom (by simp) ≫ fib, ?_⟩
  rw [Grothendieck.ι_map]
  refine Grothendieck.ext _ _ rfl ?_
  simp

end CategoryTheory.Grothendieck
