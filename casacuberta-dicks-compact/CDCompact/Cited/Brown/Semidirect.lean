/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Combinatorics.Quiver.GGraph
import CDCompact.Shared.CategoryTheory.Grothendieck
import CDCompact.Shared.CategoryTheory.EndHom
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Grothendieck
import Mathlib.CategoryTheory.SingleObj
import Mathlib.Algebra.Group.Subgroup.Basic

/-!
# The fundamental group of a `G`-graph, and the extension `Γ`

For a `G`-graph `X₁` this file builds

* `pi1 v₀`, the fundamental group of `X₁` at `v₀`, as `Quiver.FreeGroupoid` — which is *defined*
  as edge paths in `Quiver.Symmetrify X₁` modulo reducibility, i.e. exactly **closed edge paths
  reduced as words in the edges**;
* `Semi`, the semidirect product groupoid `FreeGroupoid X₁ ⋊ G`, as a `Grothendieck`
  construction over `CategoryTheory.SingleObj G`;
* `Gamma v₀`, the vertex group of `Semi` at `v₀`;
* the two maps `iTop : pi1 v₀ →* Gamma v₀` and `phiTop : Gamma v₀ →* G`, and
  **Brown's short exact sequence** `1 → π₁(X₁,v₀) → Γ → G → 1`
  (`brown_exact_sequence`), for `X₁` connected.

## Composition convention

`CategoryTheory.SingleObj G` composes morphisms in the *reverse* order (`f ≫ g = g * f`), so the
`base` of a morphism of `Semi` is an *anti*-homomorphism for the vertex-group multiplication
`x * y = x ≫ y` of `CategoryTheory.Groupoid.vertexGroup`.  No `ᵐᵒᵖ` is needed to repair this:
`pi1` and `Gamma` are defined as `EndHom _`, which multiplies the *other* way round,
`x * y = y ≫ x`.  (`EndHom` is the pre-2026 `CategoryTheory.End`, which was a synonym for
`X ⟶ X`; current Mathlib made `End` a structure, and the port keeps the old shape so that
elements of `pi1` and `Gamma` *are* morphisms.)  That is exactly the convention making `phiTop f = f.base` an honest
group homomorphism, so both maps of the sequence are homomorphisms as they stand.

This is the same convention subtlety that forces `Deck(proj) ≃* (π₁ X x₀)ᵐᵒᵖ` in the topological
theory; it is a choice of reading order for path composition and nothing more.
-/

universe u v w

open CategoryTheory Quiver

namespace IsGGraph

variable {G : Type u} {V : Type v} [Group G] [Quiver.{w} V]
  [MulAction G V] [MulAction G (Edges V)] [IsGGraph G V]

/-! ### The fundamental groupoid and the `G`-action on it -/

/-- A vertex of `X₁`, viewed as an object of the fundamental groupoid. -/
abbrev vertex (v : V) : Quiver.FreeGroupoid V := (Quiver.FreeGroupoid.of V).obj v

/-- The action of `g : G` on the fundamental groupoid of `X₁`. -/
def freeAct (g : G) : Quiver.FreeGroupoid V ⥤ Quiver.FreeGroupoid V :=
  Quiver.freeGroupoidFunctor (act g)

@[simp] theorem freeAct_obj (g : G) (v : V) : (freeAct g).obj (vertex v) = vertex (g • v) := rfl

theorem freeAct_one : freeAct (V := V) (1 : G) = Functor.id _ := by
  rw [freeAct, act_one, Quiver.freeGroupoidFunctor_id]

theorem freeAct_mul (g h : G) :
    freeAct (V := V) (g * h) = freeAct h ⋙ freeAct g := by
  rw [freeAct, act_mul, Quiver.freeGroupoidFunctor_comp, freeAct, freeAct]

/-! ### The action of `G` on edge paths -/

/-- The action of `a : G` on an edge path, with its endpoints named.

The two `eqToHom`s are identities — `(freeAct a).obj (vertex x)` *is* `vertex (a • x)`, by
definition.  Writing them out is what makes every statement below type-correct without unfolding
`Quiver.FreeGroupoid`, and hence what keeps `rw` and `simp` usable on edge paths at all. -/
def pathSMul (a : G) {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    vertex (a • x) ⟶ vertex (a • y) :=
  eqToHom (freeAct_obj a x).symm ≫ (freeAct a).map p ≫ eqToHom (freeAct_obj a y)

theorem pathSMul_eq (a : G) {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul a p = (freeAct a).map p := by
  have h1 : eqToHom (freeAct_obj a x).symm = 𝟙 (vertex (a • x)) := eqToHom_refl _ _
  have h2 : eqToHom (freeAct_obj a y) = 𝟙 (vertex (a • y)) := eqToHom_refl _ _
  rw [pathSMul, h1, h2]
  exact (Category.id_comp _).trans (Category.comp_id _)

@[simp] theorem pathSMul_id (a : G) (x : V) :
    pathSMul a (𝟙 (vertex (V := V) x)) = 𝟙 _ := by
  rw [pathSMul_eq]; exact (freeAct a).map_id _

@[simp] theorem pathSMul_comp (a : G) {x y z : V} (p : vertex (V := V) x ⟶ vertex y)
    (q : vertex (V := V) y ⟶ vertex z) :
    pathSMul a (p ≫ q) = pathSMul a p ≫ pathSMul a q := by
  rw [pathSMul_eq, pathSMul_eq, pathSMul_eq]; exact (freeAct a).map_comp p q

/-- The action on edge paths commutes with `eqToHom`.

Stated with the `eqToHom`'s proof as a bare argument rather than as `congrArg vertex h`, so that
`simp` can match it: `simp` will not look inside a proof term. -/
@[simp] theorem pathSMul_eqToHom (a : G) {x y : V} (h : vertex (V := V) x = vertex y) :
    pathSMul a (eqToHom h) =
      eqToHom (show vertex (a • x) = vertex (a • y) from congrArg (freeAct a).obj h) := by
  rw [pathSMul_eq]
  exact eqToHom_map _ _

@[simp] theorem pathSMul_inv (a : G) {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul a (Groupoid.inv p) = Groupoid.inv (pathSMul a p) := by
  rw [pathSMul_eq, pathSMul_eq]
  simp only [Groupoid.inv_eq_inv]
  exact (Functor.map_inv (freeAct a) p).trans (Groupoid.inv_eq_inv _).symm

/-- The `CategoryTheory.inv` form of `pathSMul_inv`; `simp` normalizes `Groupoid.inv` to `inv`, so
both are needed. -/
@[simp] theorem pathSMul_isoInv (a : G) {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul a (inv p) = inv (pathSMul a p) := by
  rw [pathSMul_eq, pathSMul_eq]
  exact Functor.map_inv (freeAct a) p

/-- The identity of `G` acts trivially on edge paths. -/
theorem pathSMul_one {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul 1 p = eqToHom (congrArg vertex (one_smul G x)) ≫ p ≫
      eqToHom (congrArg vertex (one_smul G y).symm) := by
  rw [pathSMul_eq, Functor.congr_hom (freeAct_one (V := V)) p]
  simp

/-- A group element equal to `1` acts trivially on edge paths.  The hypothesis is stated as an
equation rather than by substituting, because the group element occurs in the *type* of the
result. -/
theorem pathSMul_of_eq_one {a : G} (ha : a = 1) {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul a p =
      eqToHom (congrArg vertex (show a • x = x by rw [ha, one_smul])) ≫ p ≫
        eqToHom (congrArg vertex (show y = a • y by rw [ha, one_smul])) := by
  subst ha
  rw [pathSMul_one]

/-! ### Edges inside the fundamental groupoid -/

/-- An edge of `X₁`, viewed as a morphism of the fundamental groupoid. -/
abbrev edgeToHom {x y : V} (f : x ⟶ y) : vertex (V := V) x ⟶ vertex y :=
  (Quiver.FreeGroupoid.of V).map f

/-- The action of `G` on edge paths extends the action on edges. -/
@[simp] theorem pathSMul_edgeToHom (a : G) {x y : V} (f : x ⟶ y) :
    pathSMul a (edgeToHom f) = edgeToHom (homSMul a f) := rfl

theorem edgeToHom_homOfEq {x y x' y' : V} (f : x ⟶ y) (hx : x = x') (hy : y = y') :
    edgeToHom (V := V) (Quiver.homOfEq f hx hy) =
      eqToHom (congrArg vertex hx.symm) ≫ edgeToHom f ≫ eqToHom (congrArg vertex hy) := by
  subst hx; subst hy; simp

/-- A group element stabilizing an edge moves it only by transporting its endpoints. -/
theorem homSMul_eq_homOfEq {a : G} {x y : V} (f : x ⟶ y) (h : a • Edges.mk f = Edges.mk f)
    (hx : a • x = x) (hy : a • y = y) :
    homSMul a f = Quiver.homOfEq f hx.symm hy.symm := by
  have H : Edges.mk (homSMul a f) = Edges.mk f := by rw [← smul_edges_mk]; exact h
  refine eq_of_heq ((congr_arg_heq (fun e : Edges V => e.hom) H).trans ?_)
  exact (Quiver.homOfEq_heq hx.symm hy.symm f).symm

/-- **An element of the edge group `G_e` fixes the edge as a path**, up to the transport of its
endpoints.  This is the geometric content of Brown's relation (ii). -/
theorem pathSMul_edgeToHom_of_stab {a : G} {x y : V} (f : x ⟶ y)
    (h : a • Edges.mk f = Edges.mk f) (hx : a • x = x) (hy : a • y = y) :
    pathSMul a (edgeToHom f) =
      eqToHom (congrArg vertex hx) ≫ edgeToHom f ≫ eqToHom (congrArg vertex hy).symm := by
  rw [pathSMul_edgeToHom, homSMul_eq_homOfEq f h hx hy, edgeToHom_homOfEq]

/-- The action on edge paths is an action. -/
theorem pathSMul_mul (a b : G) {x y : V} (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul (a * b) p = eqToHom (congrArg vertex (mul_smul a b x)) ≫ pathSMul a (pathSMul b p) ≫
      eqToHom (congrArg vertex (mul_smul a b y).symm) := by
  rw [pathSMul_eq, pathSMul_eq, pathSMul_eq, Functor.congr_hom (freeAct_mul (V := V) a b) p]
  simp

/-- Iterated action, with the product written as a chosen group element `k`.  Stating the product
as a hypothesis rather than inline is what lets this be used when the two group elements are equal
only up to group algebra. -/
theorem pathSMul_pathSMul {a b k : G} (hk : k = a * b) {x y : V}
    (p : vertex (V := V) x ⟶ vertex y) :
    pathSMul a (pathSMul b p) =
      eqToHom (congrArg vertex (show a • b • x = k • x by rw [hk, mul_smul])) ≫ pathSMul k p ≫
        eqToHom (congrArg vertex (show k • y = a • b • y by rw [hk, mul_smul])) := by
  subst hk
  rw [pathSMul_mul]
  simp

variable (G V) in
/-- The `G`-action on the fundamental groupoid of `X₁`, as a functor out of
`CategoryTheory.SingleObj G`.  This is the datum the Grothendieck construction consumes. -/
def actFunctor : CategoryTheory.SingleObj G ⥤ Cat.{max v w, v} where
  obj _ := Cat.of (Quiver.FreeGroupoid V)
  map g := (freeAct g).toCatHom
  map_id _ := Cat.ext (freeAct_one (V := V))
  map_comp f g := Cat.ext (freeAct_mul (V := V) g f)

/-! ### The semidirect product groupoid -/

variable (G V) in
/-- The semidirect product groupoid `FreeGroupoid X₁ ⋊ G`.

Its objects are the vertices of `X₁` and a morphism `x ⟶ y` is a pair of a group element `g` and a
reduced edge path `g • x ⟶ y`. -/
abbrev Semi := Grothendieck (actFunctor G V)

/-- A vertex of `X₁`, viewed as an object of the semidirect product groupoid. -/
def semiVertex (v : V) : Semi G V := ⟨CategoryTheory.SingleObj.star G, vertex v⟩

/-- The fibres of `actFunctor` are groupoids; stated so that `IsIso.of_groupoid` applies to the
fibre component of a morphism of `Semi`. -/
instance fiberGroupoid (c : CategoryTheory.SingleObj G) :
    Groupoid ((actFunctor G V).obj c) where
  inv f := Groupoid.inv (obj := Quiver.FreeGroupoid V) f
  inv_comp f := Groupoid.inv_comp (obj := Quiver.FreeGroupoid V) f
  comp_inv f := Groupoid.comp_inv (obj := Quiver.FreeGroupoid V) f

/-- The isomorphism of `Semi` underlying the inverse of a morphism: both components are
invertible, the base in `SingleObj G` and the fibre in the fundamental groupoid. -/
noncomputable def semiIso {X Y : Semi G V} (f : X ⟶ Y) : X ≅ Y :=
  Grothendieck.isoMk
    ⟨f.base, Groupoid.inv f.base, Groupoid.comp_inv _, Groupoid.inv_comp _⟩
    ⟨f.fiber, Groupoid.inv f.fiber, Groupoid.comp_inv _, Groupoid.inv_comp _⟩

noncomputable instance : Groupoid (Semi G V) where
  inv f := (semiIso f).inv
  inv_comp f := (semiIso f).inv_hom_id
  comp_inv f := (semiIso f).hom_inv_id

/-! ### `π₁` and `Γ` -/

/-- The **fundamental group of `X₁` at `v₀`**: closed edge paths at `v₀`, reduced as words in the
edges.

`Quiver.FreeGroupoid` is *defined* as paths in `Quiver.Symmetrify X₁` modulo reducibility, so this
really is the group of reduced closed edge words, with no auxiliary construction. -/
abbrev pi1 (v₀ : V) := EndHom (vertex (V := V) v₀)

/-- **Brown's group `Γ`**: the vertex group of the semidirect product groupoid at `v₀`.

An element is a pair of a group element `g` and a reduced edge path `g • v₀ ⟶ v₀`. -/
abbrev Gamma (v₀ : V) := EndHom (semiVertex (G := G) v₀)

/-! ### The short exact sequence `1 → π₁(X₁,v₀) → Γ → G → 1` -/

/-- The projection `φ : Γ → G`, reading off the group element of a morphism of `Semi`.

This is the second map of Brown's short exact sequence. -/
def phiTop (v₀ : V) : Gamma (G := G) v₀ →* G where
  toFun f := f.base
  map_one' := rfl
  map_mul' _ _ := rfl

@[simp] theorem phiTop_apply (v₀ : V) (f : Gamma (G := G) v₀) : phiTop v₀ f = f.base := rfl

/-- The inclusion `i : π₁(X₁, v₀) → Γ`.

This is the first map of Brown's short exact sequence: **a closed edge path at `v₀`, reduced as a
word in the edges, becomes an element of `Γ`**, namely the one carrying the trivial group
element. -/
def iTop (v₀ : V) : pi1 (V := V) v₀ →* Gamma (G := G) v₀ :=
  EndHom.map (Grothendieck.ι (actFunctor G V) (CategoryTheory.SingleObj.star G)) (vertex v₀)

@[simp] theorem iTop_apply (v₀ : V) (p : pi1 (V := V) v₀) :
    iTop (G := G) v₀ p =
      (Grothendieck.ι (actFunctor G V) (CategoryTheory.SingleObj.star G)).map p := rfl

/-- The composite `φ ∘ i` is trivial: a closed edge path carries the trivial group element. -/
@[simp] theorem phiTop_iTop (v₀ : V) (p : pi1 (V := V) v₀) :
    phiTop (G := G) v₀ (iTop v₀ p) = 1 := rfl

/-- The image of `i` is contained in the kernel of `φ`: **exactness at `Γ`, easy inclusion**. -/
theorem range_iTop_le_ker (v₀ : V) :
    (iTop (G := G) v₀).range ≤ (phiTop (G := G) v₀).ker := by
  rintro _ ⟨p, rfl⟩
  exact phiTop_iTop v₀ p

/-- `i` is **injective**: a nontrivial reduced closed edge path stays nontrivial in `Γ`.

This is `Grothendieck.faithful_ι`: two morphisms of the fibre that become equal in the
semidirect product groupoid already agree, since `ι`'s base component is an isomorphism. -/
theorem iTop_injective (v₀ : V) : Function.Injective (iTop (G := G) v₀) := fun _ _ h =>
  (Grothendieck.ι (actFunctor G V) (CategoryTheory.SingleObj.star G)).map_injective h

/-- The kernel of `φ` is contained in the image of `i`: **exactness at `Γ`, hard inclusion**.

An element of `Γ` killed by `φ` carries the trivial group element, so its fibre component is a
closed edge path at `v₀`; `Grothendieck.exists_map_ι` extracts it. -/
theorem ker_le_range_iTop (v₀ : V) :
    (phiTop (G := G) v₀).ker ≤ (iTop (G := G) v₀).range := fun f hf =>
  Grothendieck.exists_map_ι (F := actFunctor G V) f hf

/-- **Exactness at `Γ`**: `im i = ker φ`. -/
theorem range_iTop_eq_ker (v₀ : V) :
    (iTop (G := G) v₀).range = (phiTop (G := G) v₀).ker :=
  le_antisymm (range_iTop_le_ker v₀) (ker_le_range_iTop v₀)

/-! ### Elements of `Γ` in components

An element of `Γ` is a group element `a` together with an edge path from `a • v₀` to `v₀`.
`gammaMk` names that pair, and the lemmas below express the group structure of `Γ` entirely in
terms of the fundamental groupoid, where the `simp` set behaves.  Downstream files should build
elements of `Γ` with `gammaMk` and never touch `Grothendieck.Hom` directly.
-/

section Components

variable {v₀ x : V}

/-- An element of `Γ`, from a group element `a` and an edge path from `a • v₀` to `v₀`. -/
def gammaMk (a : G) (p : vertex (a • v₀) ⟶ vertex v₀) : Gamma (G := G) v₀ := ⟨a, p⟩

@[simp] theorem gammaMk_base (a : G) (p : vertex (a • v₀) ⟶ vertex v₀) :
    (gammaMk a p).base = a := rfl

@[simp] theorem phiTop_gammaMk (a : G) (p : vertex (a • v₀) ⟶ vertex v₀) :
    phiTop (G := G) v₀ (gammaMk a p) = a := rfl

/-- Every element of `Γ` is of this form. -/
theorem gammaMk_surjective (f : Gamma (G := G) v₀) : ∃ a p, f = gammaMk a p := ⟨_, _, rfl⟩

/-- The unit of `Γ` is the constant path at `v₀`. -/
theorem gammaMk_one :
    (1 : Gamma (G := G) v₀) = gammaMk 1 (eqToHom (congrArg vertex (one_smul G v₀))) := rfl

/-- **The multiplication of `Γ`**: group elements multiply, and the second path is transported by
the action of the first group element before being followed by the first path.

This is the semidirect product law. -/
theorem gammaMk_mul (a b : G) (p : vertex (a • v₀) ⟶ vertex v₀)
    (q : vertex (b • v₀) ⟶ vertex v₀) :
    gammaMk a p * gammaMk b q =
      gammaMk (a * b) (eqToHom (congrArg vertex (mul_smul a b v₀)) ≫ pathSMul a q ≫ p) := by
  rw [pathSMul_eq]
  rfl

/-- The inclusion `i` in components: a closed edge path carries the trivial group element. -/
theorem iTop_eq_gammaMk (p : pi1 (V := V) v₀) :
    iTop (G := G) v₀ p = gammaMk 1 (eqToHom (congrArg vertex (one_smul G v₀)) ≫ p) := rfl

/-- Two elements of `Γ` are equal when their group elements agree and their paths agree after the
resulting transport.  This is the form to use when the two group elements are equal but not
syntactically so, which `gammaMk_inj` cannot handle. -/
theorem gammaMk_eq {a b : G} (hab : a = b) {p : vertex (a • v₀) ⟶ vertex v₀}
    {q : vertex (b • v₀) ⟶ vertex v₀}
    (h : p = eqToHom (congrArg (fun c : G => vertex (c • v₀)) hab) ≫ q) :
    gammaMk a p = gammaMk b q := by
  subst hab
  simp only [eqToHom_refl, Category.id_comp] at h
  rw [h]

/-- Two elements of `Γ` with the same group element are equal exactly when their paths are. -/
theorem gammaMk_inj {a : G} {p q : vertex (a • v₀) ⟶ vertex v₀} :
    gammaMk a p = gammaMk (v₀ := v₀) a q ↔ p = q := by
  constructor
  · intro h; injection h
  · rintro rfl; rfl

/-! ### Morphisms of `Semi` between different vertices

`gammaMk` is the case `x = y = v₀` of `homMk`.  The general form is what lets an edge path between
two arbitrary vertices be turned into a morphism of the semidirect product groupoid, and hence lets
a loop at `v₀` be assembled by *composition in `Semi`* rather than by an explicit computation with
`eqToHom`s.  Composition is the only operation used downstream, so `homMk_comp` is the whole API.
-/

section HomMk

variable {x y z : V}

/-- A morphism of the semidirect product groupoid, in components: a group element `a` together
with an edge path from `a • x` to `y`. -/
def homMk (a : G) (p : vertex (a • x) ⟶ vertex y) :
    semiVertex (G := G) x ⟶ semiVertex y := ⟨a, p⟩

@[simp] theorem homMk_base (a : G) (p : vertex (a • x) ⟶ vertex y) :
    (homMk (G := G) a p).base = a := rfl

/-- `gammaMk` is `homMk` at the base vertex. -/
theorem gammaMk_eq_homMk {v₀ : V} (a : G) (p : vertex (a • v₀) ⟶ vertex v₀) :
    gammaMk (G := G) a p = homMk a p := rfl

/-- Every morphism of `Semi` between vertices of `X₁` is of this form. -/
theorem homMk_surjective (f : semiVertex (G := G) x ⟶ semiVertex y) : ∃ a p, f = homMk a p :=
  ⟨_, _, rfl⟩

/-- Two morphisms of `Semi` are equal when their group elements agree and their paths agree after
the resulting transport. -/
theorem homMk_eq {a b : G} (hab : a = b) {p : vertex (a • x) ⟶ vertex y}
    {q : vertex (b • x) ⟶ vertex y}
    (h : p = eqToHom (congrArg (fun c : G => vertex (c • x)) hab) ≫ q) :
    homMk (G := G) a p = homMk b q := by
  subst hab
  simp only [eqToHom_refl, Category.id_comp] at h
  rw [h]

/-- The identity of `Semi` at a vertex is the constant path. -/
theorem homMk_id (x : V) :
    𝟙 (semiVertex (G := G) x) = homMk 1 (eqToHom (congrArg vertex (one_smul G x))) := rfl

/-- **Composition in `Semi`, in components**: group elements multiply and the first path is
transported by the second group element.

This is the semidirect product law; `gammaMk_mul` is its `End` form, with the factors in the
opposite order because `CategoryTheory.End` multiplies contravariantly. -/
theorem homMk_comp (a b : G) (p : vertex (a • x) ⟶ vertex y) (q : vertex (b • y) ⟶ vertex z) :
    homMk (G := G) a p ≫ homMk b q =
      homMk (b * a) (eqToHom (congrArg vertex (mul_smul b a x)) ≫ pathSMul b p ≫ q) := by
  rw [pathSMul_eq]
  rfl

end HomMk

/-! ### Two families of elements of `Γ`

Brown's generators of `Γ` are built from these two: a group element fixing a vertex gives an
element of `Γ` at that vertex (`stabElt`), and an edge path transports elements of `Γ` from one
vertex to another (`conjBy`).
-/

/-- The element of `Γ(x)` attached to a group element fixing `x`: the constant path, twisted. -/
def stabElt {a : G} {x : V} (h : a • x = x) : Gamma (G := G) x :=
  gammaMk a (eqToHom (congrArg vertex h))

@[simp] theorem phiTop_stabElt {a : G} (h : a • v₀ = v₀) :
    phiTop (G := G) v₀ (stabElt h) = a := rfl

theorem stabElt_one (h : (1 : G) • v₀ = v₀) : stabElt (G := G) h = 1 := rfl

theorem stabElt_mul {a b : G} (ha : a • v₀ = v₀) (hb : b • v₀ = v₀)
    (hab : (a * b) • v₀ = v₀) :
    stabElt (G := G) hab = stabElt ha * stabElt hb := by
  rw [stabElt, stabElt, stabElt, gammaMk_mul, gammaMk_inj]
  simp

/-- **The vertex group `G_v` inside `Γ`.**  This is Brown's `ι_v` at the base vertex; the general
`ι_v` is this composed with conjugation along the tree path. -/
def stabHom (v₀ : V) : vertexStab G v₀ →* Gamma (G := G) v₀ where
  toFun a := stabElt (a.2 : (a : G) • v₀ = v₀)
  map_one' := rfl
  map_mul' _ _ := stabElt_mul _ _ _

@[simp] theorem stabHom_apply (v₀ : V) (a : vertexStab G v₀) :
    stabHom v₀ a = stabElt (a.2 : (a : G) • v₀ = v₀) := rfl

@[simp] theorem phiTop_stabHom (v₀ : V) (a : vertexStab G v₀) :
    phiTop (G := G) v₀ (stabHom v₀ a) = (a : G) := rfl

/-- An element of `Γ(x)` conjugated to `Γ(v₀)` along the edge path `t`. -/
def conjElt (t : vertex (V := V) v₀ ⟶ vertex x) (a : G) (q : vertex (a • x) ⟶ vertex x) :
    Gamma (G := G) v₀ :=
  gammaMk a (pathSMul a t ≫ q ≫ Groupoid.inv t)

@[simp] theorem phiTop_conjElt (t : vertex (V := V) v₀ ⟶ vertex x) (a : G)
    (q : vertex (a • x) ⟶ vertex x) : phiTop (G := G) v₀ (conjElt t a q) = a := rfl

theorem conjElt_one (t : vertex (V := V) v₀ ⟶ vertex x) :
    conjElt (G := G) t 1 (eqToHom (congrArg vertex (one_smul G x))) = 1 := by
  rw [conjElt, gammaMk_one, gammaMk_inj, pathSMul_one]
  simp

theorem conjElt_mul (t : vertex (V := V) v₀ ⟶ vertex x) (a b : G)
    (p : vertex (a • x) ⟶ vertex x) (q : vertex (b • x) ⟶ vertex x) :
    conjElt (G := G) t (a * b)
        (eqToHom (congrArg vertex (mul_smul a b x)) ≫ pathSMul a q ≫ p) =
      conjElt t a p * conjElt t b q := by
  rw [conjElt, conjElt, conjElt, gammaMk_mul, gammaMk_inj, pathSMul_mul a b t]
  simp

/-- **Conjugation along an edge path**, as a group isomorphism `Γ(x) → Γ(v₀)`.

Together with `stabHom` this is all that is needed to build Brown's `ι_v`: a vertex group sits
inside `Γ` at its own vertex, and the tree path carries it to the base vertex. -/
def conjBy (t : vertex (V := V) v₀ ⟶ vertex x) : Gamma (G := G) x →* Gamma (G := G) v₀ where
  toFun f := conjElt t f.base f.fiber
  map_one' := conjElt_one t
  map_mul' f g := by
    obtain ⟨a, p, rfl⟩ := gammaMk_surjective f
    obtain ⟨b, q, rfl⟩ := gammaMk_surjective g
    rw [gammaMk_mul]
    exact conjElt_mul t a b p q

@[simp] theorem conjBy_gammaMk (t : vertex (V := V) v₀ ⟶ vertex x) (a : G)
    (q : vertex (a • x) ⟶ vertex x) : conjBy (G := G) t (gammaMk a q) = conjElt t a q := rfl

/-- Conjugation does not change the group element, so it commutes with `φ`. -/
@[simp] theorem phiTop_conjBy (t : vertex (V := V) v₀ ⟶ vertex x) (f : Gamma (G := G) x) :
    phiTop (G := G) v₀ (conjBy t f) = phiTop (G := G) x f := rfl

end Components

/-- `X₁` is **connected**: any two vertices are joined by an edge path. -/
def IsConnectedGraph (V : Type v) [Quiver.{w} V] : Prop :=
  ∀ x y : V, Nonempty (vertex (V := V) x ⟶ vertex y)

/-- `φ` is surjective exactly when `X₁` is connected: a group element `g` is hit by any edge
path from `g • v₀` to `v₀`. -/
theorem phiTop_surjective (v₀ : V) (hconn : IsConnectedGraph V) :
    Function.Surjective (phiTop (G := G) v₀) := by
  intro g
  obtain ⟨p⟩ := hconn (g • v₀) v₀
  exact ⟨⟨g, p⟩, rfl⟩

/-- **Brown's short exact sequence** `1 → π₁(X₁,v₀) → Γ → G → 1` for a connected `G`-graph `X₁`.

The first map sends a reduced closed edge path at `v₀` to the element of `Γ` carrying the trivial
group element; the second reads off the group element.  Exactness holds at all three places. -/
theorem brown_exact_sequence (v₀ : V) (hconn : IsConnectedGraph V) :
    Function.Injective (iTop (G := G) v₀) ∧
      (iTop (G := G) v₀).range = (phiTop (G := G) v₀).ker ∧
      Function.Surjective (phiTop (G := G) v₀) :=
  ⟨iTop_injective v₀, range_iTop_eq_ker v₀, phiTop_surjective v₀ hconn⟩

end IsGGraph
