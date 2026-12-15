/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Presentation
import Mathlib.GroupTheory.Subgroup.Centralizer

/-!
# The moduli of representations of `Γ`

Fix `D : BrownData G` and a representation `ρ₀ : G →* 𝔾`.  This file constructs, for every point

`τ ∈ M = ∏_{e ∈ E} C_𝔾(ρ₀(G_e))`,

a representation `ρ_τ : Γ →* 𝔾`, given on generators by

* `ρ_τ(ι_v(a)) = τ_v⁻¹ ρ₀(a) τ_v` for `v ∈ V`, `a ∈ G_v`;
* `ρ_τ(x_e) = τ_{s(e)}⁻¹ τ_e⁻¹ ρ₀(g_e) τ_{w(e)}` for `e ∈ E`;

where `τ_v = τ_{e_k} ⋯ τ_{e_1}` is the product along the unique path `v₀ → v` in the spanning tree.

This is the algebraic content of [SC25, Thm. 5.2].

## Main definitions

* `BrownData.Moduli`: the product of centralizers `M`.
* `BrownData.tauV`: the element `τ_v` attached to a vertex.
* `BrownData.repr`: the representation `ρ_τ`.

## Main results

* `BrownData.constructionModuli`: `ρ_τ` is the unique homomorphism with the prescribed values on
  generators.
* `BrownData.repr_one`: at the base point `𝟙 ∈ M` one gets the *universal* representation `ρ₀ ∘ φ`.

## Source

[SC25, Thm. 5.2] (construction of the moduli), for any Lie group and any `G`-graph with Brown
data, faithful or not, so it applies verbatim to the `Ĝ`-action of [PSC25].
-/

universe u

namespace BrownData

variable {G : Type u} [Group G] (D : BrownData G)
variable {𝔾 : Type*} [Group 𝔾] (ρ₀ : G →* 𝔾)

/-! ### The moduli space -/

/-- The centralizer `C_𝔾(ρ₀(G_e))` of the image of an edge group. -/
def edgeCentralizer (e : D.E) : Subgroup 𝔾 :=
  Subgroup.centralizer (ρ₀ '' (D.Ge e : Set G))

/-- The **moduli of representations** `M = ∏_{e ∈ E} C_𝔾(ρ₀(G_e))`.

Purely as a set this is a product of subgroups of `𝔾`; the manifold structure that makes it a
moduli *space* is supplied separately (see `CD/Moduli/Smooth.lean`), because Mathlib has no
closed-subgroup theorem to produce it. -/
abbrev Moduli : Type _ := ∀ e : D.E, D.edgeCentralizer ρ₀ e

variable {D ρ₀}

/-- The defining property of a point of the moduli: `τ_e` commutes with `ρ₀(a)` for `a ∈ G_e`. -/
theorem moduli_commute (τ : D.Moduli ρ₀) (e : D.E) {a : G} (ha : a ∈ D.Ge e) :
    ρ₀ a * (τ e : 𝔾) = (τ e : 𝔾) * ρ₀ a :=
  Subgroup.mem_centralizer_iff.1 (τ e).2 (ρ₀ a) ⟨a, ha, rfl⟩

variable (D ρ₀)

/-! ### The element `τ_v` -/

/-- The element `τ_v = τ_{e_k} τ_{e_{k-1}} ⋯ τ_{e_1}`, the product of the `τ_e` along the unique
path `v₀ → v` in the spanning tree, taken with the *most recent edge on the left*.

Note the order: `τ_v = τ_{par v} * τ_{src (par v)}`. -/
def tauV (τ : D.Moduli ρ₀) (v : D.V) : 𝔾 :=
  if h : (D.par v).isSome then
    (τ ((D.par v).get h) : 𝔾) * tauV τ (D.src ((D.par v).get h))
  else 1
termination_by D.depth v
decreasing_by exact D.depth_lt (Option.some_get h).symm

variable {D ρ₀}

@[simp]
theorem tauV_root (τ : D.Moduli ρ₀) : D.tauV ρ₀ τ D.root = 1 := by
  rw [tauV, dite_eq_right]
  simp [D.par_root]

theorem tauV_par (τ : D.Moduli ρ₀) {v : D.V} {e : D.E} (h : D.par v = some e) :
    D.tauV ρ₀ τ v = (τ e : 𝔾) * D.tauV ρ₀ τ (D.src e) := by
  have hs : (D.par v).isSome := by rw [h]; rfl
  have hget : (D.par v).get hs = e := Option.some_inj.1 ((Option.some_get hs).trans h)
  rw [tauV, dite_eq_left hs, hget]

/-- At the identity point of the moduli, every `τ_v` is trivial. -/
@[simp]
theorem tauV_one (v : D.V) : D.tauV ρ₀ (1 : D.Moduli ρ₀) v = 1 := by
  induction v using D.tree_induction with
  | hroot => exact tauV_root _
  | hstep v e h ih => rw [tauV_par _ h, ih]; simp

/-! ### The representation `ρ_τ` -/

variable (D ρ₀)

/-- The value of `ρ_τ` on the edge generator `x_e`. -/
def reprX (τ : D.Moduli ρ₀) (e : D.E) : 𝔾 :=
  (D.tauV ρ₀ τ (D.src e))⁻¹ * (τ e : 𝔾)⁻¹ * ρ₀ (D.g e) * D.tauV ρ₀ τ (D.tgt e)

/-- The restriction of `ρ_τ` to the vertex group `G_v`, namely `a ↦ τ_v⁻¹ ρ₀(a) τ_v`. -/
def reprV (τ : D.Moduli ρ₀) (v : D.V) : D.Gv v →* 𝔾 :=
  ((MulAut.conj (D.tauV ρ₀ τ v)⁻¹).toMonoidHom).comp (ρ₀.comp (D.Gv v).subtype)

@[simp]
theorem reprV_apply (τ : D.Moduli ρ₀) (v : D.V) (a : D.Gv v) :
    D.reprV ρ₀ τ v a = (D.tauV ρ₀ τ v)⁻¹ * ρ₀ (a : G) * D.tauV ρ₀ τ v := by
  simp [reprV]

/-- Relations of type (i) hold: a tree edge maps to the identity. -/
theorem reprX_eq_one_of_mem_T (τ : D.Moduli ρ₀) {e : D.E} (he : e ∈ D.T) :
    D.reprX ρ₀ τ e = 1 := by
  obtain ⟨v, hv⟩ := he
  have htgt : D.tgt e = v := D.par_tgt hv
  have hg : D.g e = 1 := D.par_g hv
  rw [reprX, htgt, hg, tauV_par τ hv]
  simp

/-- Relations of type (ii) hold.  This is the only place where the defining property of the moduli
— that `τ_e` centralizes `ρ₀(G_e)` — is used. -/
theorem reprX_conj (τ : D.Moduli ρ₀) (e : D.E) (a : D.Ge e) :
    (D.reprX ρ₀ τ e)⁻¹ * D.reprV ρ₀ τ (D.src e) ⟨(a : G), D.edge_le_src e a.2⟩ * D.reprX ρ₀ τ e =
      D.reprV ρ₀ τ (D.tgt e)
        ⟨(D.g e)⁻¹ * (a : G) * D.g e, D.edge_le_tgt e (a : G) a.2⟩ := by
  have hc : ρ₀ (a : G) * (τ e : 𝔾) = (τ e : 𝔾) * ρ₀ (a : G) := moduli_commute τ e a.2
  simp only [reprX, reprV_apply, map_mul, map_inv]
  -- Expand, cancel the `τ_{s(e)}` conjugation, then move `τ_e` across `ρ₀ a`.
  have hτ : (τ e : 𝔾) * ρ₀ (a : G) * (τ e : 𝔾)⁻¹ = ρ₀ (a : G) := by
    rw [← hc]; group
  calc
    ((D.tauV ρ₀ τ (D.src e))⁻¹ * (τ e : 𝔾)⁻¹ * ρ₀ (D.g e) * D.tauV ρ₀ τ (D.tgt e))⁻¹ *
        ((D.tauV ρ₀ τ (D.src e))⁻¹ * ρ₀ (a : G) * D.tauV ρ₀ τ (D.src e)) *
        ((D.tauV ρ₀ τ (D.src e))⁻¹ * (τ e : 𝔾)⁻¹ * ρ₀ (D.g e) * D.tauV ρ₀ τ (D.tgt e))
        = (D.tauV ρ₀ τ (D.tgt e))⁻¹ * ((ρ₀ (D.g e))⁻¹ *
            ((τ e : 𝔾) * ρ₀ (a : G) * (τ e : 𝔾)⁻¹) * ρ₀ (D.g e)) *
            D.tauV ρ₀ τ (D.tgt e) := by group
    _ = (D.tauV ρ₀ τ (D.tgt e))⁻¹ * ((ρ₀ (D.g e))⁻¹ * ρ₀ (a : G) * ρ₀ (D.g e)) *
            D.tauV ρ₀ τ (D.tgt e) := by rw [hτ]

/-- **The representation `ρ_τ` attached to a point `τ` of the moduli.** -/
def repr (τ : D.Moduli ρ₀) : D.Γ →* 𝔾 :=
  D.lift (D.reprX ρ₀ τ) (D.reprV ρ₀ τ)
    (fun _ he => D.reprX_eq_one_of_mem_T ρ₀ τ he)
    (fun e a => D.reprX_conj ρ₀ τ e a)

@[simp]
theorem repr_x (τ : D.Moduli ρ₀) (e : D.E) :
    D.repr ρ₀ τ (D.x e) =
      (D.tauV ρ₀ τ (D.src e))⁻¹ * (τ e : 𝔾)⁻¹ * ρ₀ (D.g e) * D.tauV ρ₀ τ (D.tgt e) :=
  D.lift_x _ _ _ _ e

@[simp]
theorem repr_ι (τ : D.Moduli ρ₀) (v : D.V) (a : D.Gv v) :
    D.repr ρ₀ τ (D.ι v a) = (D.tauV ρ₀ τ v)⁻¹ * ρ₀ (a : G) * D.tauV ρ₀ τ v := by
  rw [repr, D.lift_ι, reprV_apply]

/-! ### The theorem -/

/-- **Construction of the moduli of representations.**

For each point `τ` of the moduli `M = ∏_{e ∈ E} C_𝔾(ρ₀(G_e))` there is a *unique* homomorphism
`ρ_τ : Γ →* 𝔾` with

* `ρ_τ(ι_v(a)) = τ_v⁻¹ ρ₀(a) τ_v`,
* `ρ_τ(x_e) = τ_{s(e)}⁻¹ τ_e⁻¹ ρ₀(g_e) τ_{w(e)}`.

Existence is `BrownData.repr`; uniqueness holds because the `x_e` and the `ι_v(a)` generate `Γ`. -/
theorem constructionModuli (τ : D.Moduli ρ₀) :
    ∃! ρ : D.Γ →* 𝔾,
      (∀ (v : D.V) (a : D.Gv v), ρ (D.ι v a) = (D.tauV ρ₀ τ v)⁻¹ * ρ₀ (a : G) * D.tauV ρ₀ τ v) ∧
      (∀ e : D.E, ρ (D.x e) =
        (D.tauV ρ₀ τ (D.src e))⁻¹ * (τ e : 𝔾)⁻¹ * ρ₀ (D.g e) * D.tauV ρ₀ τ (D.tgt e)) := by
  refine ⟨D.repr ρ₀ τ, ⟨fun v a => D.repr_ι ρ₀ τ v a, fun e => D.repr_x ρ₀ τ e⟩, ?_⟩
  rintro ρ ⟨hι, hx⟩
  refine D.hom_ext (fun e => ?_) (fun v a => ?_)
  · rw [hx e, D.repr_x]
  · rw [hι v a, D.repr_ι]

/-- **The base point of the moduli gives the universal representation.**

At `τ = 𝟙` every `τ_v` is trivial, so `ρ_𝟙 = ρ₀ ∘ φ` factors through `G`.  In [SC25] this
is the point `𝟙 ∈ M` singled out by `universalIsUnique`. -/
theorem repr_one : D.repr ρ₀ (1 : D.Moduli ρ₀) = ρ₀.comp D.φ := by
  refine D.hom_ext (fun e => ?_) (fun v a => ?_) <;> simp

end BrownData
