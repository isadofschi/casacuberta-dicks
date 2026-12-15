/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkRep

/-!
# The tethered quotient functor `FreeGroupoid K ⥤ SingleObj (pi1 K v₀)`

Given connectors `c v : v₀ ⟶ v`, a morphism `m : x ⟶ y` of the free groupoid goes to the class of
the loop `c x ≫ m ≫ (c y)⁻¹` in `pi1 K v₀` (`tq`). Attaching loops go to `1` (`tq_loop`).
-/

open CategoryTheory

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G) (v₀ : K.V)
  (c : ∀ v : K.V, vtx K v₀ ⟶ vtx K v)

/-- **The tethered quotient functor.** -/
noncomputable def tq : Quiver.FreeGroupoid K.V ⥤ SingleObj (pi1 K v₀) where
  obj _ := SingleObj.star _
  map {a b} m := (QuotientGroup.mk (tl c (y := objV a) (z := objV b) m) : pi1 K v₀)
  map_id a := by
    rw [SingleObj.id_as_one]
    show (QuotientGroup.mk (tl c (𝟙 (vtx K (objV a)))) : pi1 K v₀) = 1
    rw [tl_id, QuotientGroup.mk_one]
  map_comp {a b d} p q := by
    rw [SingleObj.comp_as_mul]
    show (QuotientGroup.mk (tl c (y := objV a) (z := objV d) (p ≫ q)) : pi1 K v₀) =
      QuotientGroup.mk (tl c (y := objV b) (z := objV d) q) *
        QuotientGroup.mk (tl c (y := objV a) (z := objV b) p)
    rw [← QuotientGroup.mk_mul]
    exact congrArg _ (tl_comp c (x := objV a) (y := objV b) (z := objV d) p q)

variable {K v₀ c}

lemma tq_map {a b : Quiver.FreeGroupoid K.V} (m : a ⟶ b) :
    (tq K v₀ c).map m = (QuotientGroup.mk (tl c (y := objV a) (z := objV b) m) : pi1 K v₀) :=
  rfl

private lemma loopconj {D : Type*} [Groupoid D] {a b e : D} (x : e ⟶ a) (h : a = b)
    (h' : b = a) (ℓ : b ⟶ b) :
    x ≫ eqToHom h ≫ ℓ ≫ eqToHom h' ≫ Groupoid.inv x =
      x ≫ eqToHom h ≫ ℓ ≫ inv (eqToHom h) ≫ inv x := by
  subst h; simp [Groupoid.inv_eq_inv]

/-- **Attaching loops die**, after any `eqToHom` conjugation. -/
lemma tq_loop (σ : K.F) {a : Quiver.FreeGroupoid K.V} (h : a = vtx K (K.base σ)) :
    (tq K v₀ c).map (eqToHom h ≫ loop K σ ≫ eqToHom h.symm) = 1 := by
  rw [tq_map]
  show (QuotientGroup.mk _ : pi1 K v₀) = 1
  rw [QuotientGroup.eq_one_iff]
  apply Subgroup.subset_normalClosure
  refine ⟨σ, c (objV a) ≫ eqToHom h, ?_⟩
  show (c (objV a) ≫ (eqToHom h ≫ loop K σ ≫ eqToHom h.symm) ≫ Groupoid.inv (c (objV a)) :
    vtx K v₀ ⟶ vtx K v₀) = _
  simp only [Groupoid.inv_eq_inv, IsIso.inv_comp, Category.assoc]
  exact loopconj _ _ _ _

end CDCompact.Comb.CombComplex
