/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.BrownData
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.Tactic.Group

/-!
# Brown's presentation of the extension `Γ`

Given `D : BrownData G`, this file builds the group

`Γ = (FreeGroup E ∗ (∗_{v ∈ V} G_v)) / ⟪R⟫`

where `R` consists of Brown's relations

* (i)  `x_e = 1` for every tree edge `e ∈ T`;
* (ii) `x_e⁻¹ ι_{s(e)}(a) x_e = ι_{w(e)}(g_e⁻¹ a g_e)` for every `e ∈ E` and `a ∈ G_e`.

Brown's theorem says that this group *is* the extension of `G` by `π₁(X₁)`; the Lean statements do not
use that, and take the presentation as the definition of `Γ`.

Note that Mathlib's `PresentedGroup` cannot be used here: it presents quotients of *free* groups,
whereas `Γ` is a quotient of a free product of a free group with the vertex groups.

## Main definitions

* `BrownData.Pre`: the free product `FreeGroup E ∗ (∗_v G_v)` before imposing relations.
* `BrownData.Γ`: the presented group.
* `BrownData.x`, `BrownData.ι`: the generators of `Γ`.
* `BrownData.lift`: the universal property of the presentation — the workhorse of this development.
* `BrownData.hom_ext`, `BrownData.eq_top_of_gens`: uniqueness and generation.
* `BrownData.φ`: the projection `Γ →* G`.
-/

universe u v w

namespace BrownData

variable {G : Type u} [Group G] (D : BrownData G)

/-! ### The free product before relations -/

/-- The vertex group `G_v` viewed as a type. -/
def VertexGroup (v : D.V) : Type u := (D.Gv v : Subgroup G)

/-- The group structure on `G_v`, fixed once so that every instance on the free product goes
through `Subgroup.toGroup` (otherwise `Monoid` is found via `SubmonoidClass.toMonoid` and `rw`
with `map_inv` fails to unify the two paths). -/
instance (v : D.V) : Group (D.VertexGroup v) := Subgroup.toGroup _

/-- The free product `FreeGroup E ∗ (∗_{v ∈ V} G_v)`, of which `Γ` is a quotient. -/
abbrev Pre :=
  Monoid.Coprod (FreeGroup D.E) (Monoid.CoprodI D.VertexGroup)

/-- The generator `x_e` of `Pre`, for an edge representative `e`. -/
def px (e : D.E) : D.Pre := Monoid.Coprod.inl (FreeGroup.of e)

/-- The canonical inclusion `G_v →* Pre` of a vertex group. -/
def pι (v : D.V) : D.Gv v →* D.Pre :=
  (Monoid.Coprod.inr : Monoid.CoprodI D.VertexGroup →* D.Pre).comp
    (Monoid.CoprodI.of (M := D.VertexGroup) (i := v))

/-- Brown's relations.  The first set is relations of type (i), the second of type (ii). -/
def rels : Set D.Pre :=
  {y | ∃ e ∈ D.T, y = D.px e} ∪
  {y | ∃ (e : D.E) (a : D.Ge e),
      y = (D.px e)⁻¹ * D.pι (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * D.px e *
        (D.pι (D.tgt e) ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩)⁻¹}

/-- **Brown's group** `Γ`: the free product of the free group on the edge representatives with the
vertex groups, modulo Brown's relations. -/
abbrev Γ := D.Pre ⧸ Subgroup.normalClosure D.rels


/-- The quotient map `Pre →* Γ`. -/
def mkΓ : D.Pre →* D.Γ := QuotientGroup.mk' (Subgroup.normalClosure D.rels)

theorem mkΓ_surjective : Function.Surjective D.mkΓ := QuotientGroup.mk'_surjective _

/-- The generator `x_e` of `Γ`. -/
def x (e : D.E) : D.Γ := D.mkΓ (D.px e)

/-- The canonical map `G_v →* Γ` from a vertex group. -/
def ι (v : D.V) : D.Gv v →* D.Γ := D.mkΓ.comp (D.pι v)

/-! ### The universal property -/

variable {H : Type*} [Group H]

/-- The homomorphism `Pre →* H` determined by a family of values on the generators. -/
def preLift (fx : D.E → H) (fv : ∀ v : D.V, D.Gv v →* H) : D.Pre →* H :=
  Monoid.Coprod.lift (FreeGroup.lift fx) (Monoid.CoprodI.lift fv)

@[simp]
theorem preLift_px (fx : D.E → H) (fv : ∀ v : D.V, D.Gv v →* H) (e : D.E) :
    D.preLift fx fv (D.px e) = fx e := by
  simp [preLift, px]

@[simp]
theorem preLift_pι (fx : D.E → H) (fv : ∀ v : D.V, D.Gv v →* H) (v : D.V) (a : D.Gv v) :
    D.preLift fx fv (D.pι v a) = fv v a := by
  simp only [preLift, pι]
  exact Monoid.CoprodI.lift_of (M := D.VertexGroup) fv a

/-- **The universal property of Brown's presentation.**

To define a homomorphism `Γ →* H` it suffices to give a value `fx e` for each edge generator and a
homomorphism `fv v : G_v →* H` for each vertex group, subject to Brown's two families of relations.

This is the workhorse of the whole development: both the projection `φ : Γ →* G` and the
representations `ρ_τ : Γ →* 𝔾` of the moduli are instances of it. -/
def lift (fx : D.E → H) (fv : ∀ v : D.V, D.Gv v →* H)
    (h₁ : ∀ e ∈ D.T, fx e = 1)
    (h₂ : ∀ (e : D.E) (a : D.Ge e),
      (fx e)⁻¹ * fv (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * fx e =
        fv (D.tgt e) ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩) :
    D.Γ →* H :=
  QuotientGroup.lift _ (D.preLift fx fv) (by
    refine Subgroup.normalClosure_le_normal ?_
    rintro y (⟨e, he, rfl⟩ | ⟨e, a, rfl⟩)
    · simp [MonoidHom.mem_ker, h₁ e he]
    · simp only [SetLike.mem_coe, MonoidHom.mem_ker, map_mul, map_inv, preLift_px, preLift_pι]
      rw [mul_inv_eq_one, ← h₂ e a]
      )

@[simp]
theorem lift_x (fx : D.E → H) (fv : ∀ v : D.V, D.Gv v →* H) (h₁ h₂) (e : D.E) :
    D.lift fx fv h₁ h₂ (D.x e) = fx e := by
  simp only [x, mkΓ, QuotientGroup.mk'_apply, lift, QuotientGroup.lift_mk, preLift_px]

@[simp]
theorem lift_ι (fx : D.E → H) (fv : ∀ v : D.V, D.Gv v →* H) (h₁ h₂) (v : D.V) (a : D.Gv v) :
    D.lift fx fv h₁ h₂ (D.ι v a) = fv v a := by
  simp only [ι, mkΓ, MonoidHom.coe_comp, Function.comp_apply, QuotientGroup.mk'_apply, lift,
    QuotientGroup.lift_mk, preLift_pι]


/-! ### The relations, as theorems in `Γ`

`lift` consumes the relations as hypotheses; these are the same relations as *facts* about `Γ`
itself, which is what a construction going **into** `Γ` needs. -/

/-- **Relation (i)**: a tree edge is trivial in `Γ`. -/
theorem x_eq_one_of_mem_T {e : D.E} (he : e ∈ D.T) : D.x e = 1 := by
  have hmem : D.px e ∈ Subgroup.normalClosure D.rels :=
    Subgroup.subset_normalClosure (Or.inl ⟨e, he, rfl⟩)
  rw [x, mkΓ, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
  exact hmem

/-- **Relation (ii)**: conjugating a vertex-group element across an edge. -/
theorem x_inv_mul_ι_mul_x (e : D.E) (a : D.Ge e) :
    (D.x e)⁻¹ * D.ι (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * D.x e =
      D.ι (D.tgt e) ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩ := by
  have hmem : (D.px e)⁻¹ * D.pι (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * D.px e *
      (D.pι (D.tgt e) ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩)⁻¹ ∈
      Subgroup.normalClosure D.rels :=
    Subgroup.subset_normalClosure (Or.inr ⟨e, a, rfl⟩)
  have h : D.mkΓ ((D.px e)⁻¹ * D.pι (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * D.px e *
      (D.pι (D.tgt e) ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩)⁻¹) = 1 := by
    rw [mkΓ, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
    exact hmem
  rw [map_mul, map_mul, map_mul, map_inv, map_inv] at h
  rw [← mul_inv_eq_one]
  exact h

/-- Relation (ii) in the form that reads a conjugate *out* of the edge group. -/
theorem ι_mul_x (e : D.E) (a : D.Ge e) :
    D.ι (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * D.x e =
      D.x e * D.ι (D.tgt e) ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩ := by
  rw [← D.x_inv_mul_ι_mul_x e a]
  group
/-! ### Generation and uniqueness -/

/-- A subgroup of `Γ` containing all the generators is the whole of `Γ`.

This is what makes the differentiability statement in `CD.Moduli.Smooth` provable: one shows the
set of words inducing a smooth map is a subgroup, and that it contains the generators. -/
theorem eq_top_of_gens (S : Subgroup D.Γ) (hx : ∀ e, D.x e ∈ S)
    (hι : ∀ (v : D.V) (a : D.Gv v), D.ι v a ∈ S) : S = ⊤ := by
  -- The free-group half.
  have hinl : ∀ m : FreeGroup D.E, D.mkΓ (Monoid.Coprod.inl m) ∈ S := by
    intro m
    have : (⊤ : Subgroup (FreeGroup D.E)) ≤
        S.comap (D.mkΓ.comp (Monoid.Coprod.inl : FreeGroup D.E →* D.Pre)) := by
      rw [← FreeGroup.closure_range_of D.E]
      refine Subgroup.closure_le _ |>.2 ?_
      rintro _ ⟨e, rfl⟩
      exact hx e
    exact this (Subgroup.mem_top m)
  -- The vertex-group half.
  have hinr : ∀ n : Monoid.CoprodI D.VertexGroup, D.mkΓ (Monoid.Coprod.inr n) ∈ S := by
    intro n
    induction n using Monoid.CoprodI.induction_on with
    | one => simp
    | of v a => exact hι v a
    | mul p q hp hq => simpa [map_mul] using S.mul_mem hp hq
  rw [Subgroup.eq_top_iff']
  intro z
  obtain ⟨y, rfl⟩ := D.mkΓ_surjective z
  induction y using Monoid.Coprod.induction_on with
  | inl m => exact hinl m
  | inr n => exact hinr n
  | mul p q hp hq => simpa [map_mul] using S.mul_mem hp hq

/-- Two homomorphisms out of `Γ` agreeing on all generators are equal. -/
theorem hom_ext {f g : D.Γ →* H} (hx : ∀ e, f (D.x e) = g (D.x e))
    (hι : ∀ (v : D.V) (a : D.Gv v), f (D.ι v a) = g (D.ι v a)) : f = g := by
  have h : MonoidHom.eqLocus f g = ⊤ := D.eq_top_of_gens _ hx hι
  refine MonoidHom.ext fun z => ?_
  have hz : z ∈ MonoidHom.eqLocus f g := by rw [h]; trivial
  exact hz

/-! ### The projection to `G` -/

/-- The projection `φ : Γ →* G`, sending `x_e ↦ g_e` and acting as the inclusion on each vertex
group.  Its kernel is Brown's copy of `π₁(X₁)`. -/
def φ : D.Γ →* G :=
  D.lift D.g (fun v => (D.Gv v).subtype) (fun _ he => D.g_eq_one_of_mem_T he)
    (fun e a => by simp)

@[simp] theorem φ_x (e : D.E) : D.φ (D.x e) = D.g e := D.lift_x _ _ _ _ e

@[simp] theorem φ_ι (v : D.V) (a : D.Gv v) : D.φ (D.ι v a) = (a : G) := D.lift_ι _ _ _ _ v a

end BrownData
