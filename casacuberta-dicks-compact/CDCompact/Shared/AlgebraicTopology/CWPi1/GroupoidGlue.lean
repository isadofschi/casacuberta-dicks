/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Pushout
import TauCeti.CategoryTheory.Groupoid.SingleObj
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.Tactic.Group
import Mathlib.Topology.Connected.Basic

/-!
# Homomorphisms out of a fundamental group, glued along a retraction

Let `Z` be a space covered by the interiors of two sets `A` and `B`. A homomorphism out of
`π₁(Z, z)` is obtained from functors out of the fundamental groupoids of `A` and `B` which agree on
`A ∩ B` (`TauCeti.FundamentalGroupoid.glueTwo`), with **no connectedness assumption** on `A ∩ B`.
This file specializes the gluing to the two kinds of functors used when a single cell is attached:

* On `A`, which retracts by `r : A → W` onto a path-connected space `W` with basepoint `w`, the
  functor `FundamentalGroupoid.map r ⋙ FundamentalGroupoid.conjFunctor w τ ι`: a path `p` is sent
  to `ι` of the loop `τ (r a) ≫ r p ≫ (τ (r b))⁻¹` at `w`, for chosen paths `τ x` from `w` to `x`
  and a homomorphism `ι : π₁(W, w) →* K`.
* On `B`, usually an open cell, the coboundary functor `FundamentalGroupoid.coboundary g` of a
  function `g : B → K`, which sends every path from `a` to `b` to `(g b)⁻¹ * g a`.

## Main definitions

* `FundamentalGroupoid.coboundary`: the functor to `SingleObj K` given by a function to `K`.
* `FundamentalGroupoid.conjFunctor`: the functor to `SingleObj K` given by a homomorphism out of
  a vertex group and a choice of paths out of the basepoint.
* `FundamentalGroupoid.functorHom`: the homomorphism `π₁(Z, z) →* K` underlying a functor
  `Π(Z) ⥤ SingleObj K`.

## Main results

* `FundamentalGroupoid.eq_coboundary_of_map_eq_one`: a functor to `SingleObj K` out of a
  path-connected fundamental groupoid that is trivial on the loops at one point is a coboundary.
* `FundamentalGroupoid.glueTwo_map_left`, `FundamentalGroupoid.glueTwo_map_right`: the glued
  functor on paths in `A` and in `B`.
-/

open CategoryTheory Set Topology

namespace FundamentalGroupoid

/-- The morphism of the fundamental groupoid given by a path. -/
abbrev pathHom {X : Type*} [TopologicalSpace X] {x y : X} (p : Path x y) : mk x ⟶ mk y :=
  Path.Homotopic.Quotient.mk p

/-! ### Paths inside a subset -/

/-- A path all of whose points lie in `S`, as a path in `S`. -/
def pathIn {Z : Type*} [TopologicalSpace Z] {S : Set Z} {u v : Z} (p : Path u v)
    (hp : ∀ t, p t ∈ S) : Path (⟨u, p.source ▸ hp 0⟩ : S) ⟨v, p.target ▸ hp 1⟩ where
  toFun t := ⟨p t, hp t⟩
  continuous_toFun := by fun_prop
  source' := Subtype.ext p.source
  target' := Subtype.ext p.target

theorem map_pathHom_pathIn {Z : Type*} [TopologicalSpace Z] {S : Set Z} {u v : Z}
    (p : Path u v) (hp : ∀ t, p t ∈ S) :
    (map (ContinuousMap.subtypeVal S)).map
      (pathHom (pathIn p hp)) = pathHom p :=
  rfl

/-- Paths from `y` to every point of a path-connected space, constant at `y`. -/
noncomputable def basePaths {W : Type*} [TopologicalSpace W] [PathConnectedSpace W] (y : W)
    (x : W) : Path y x := by
  classical
  exact if hx : y = x then hx ▸ Path.refl y else PathConnectedSpace.somePath y x

@[simp]
theorem basePaths_self {W : Type*} [TopologicalSpace W] [PathConnectedSpace W] (y : W) :
    basePaths y y = Path.refl y := by
  simp [basePaths]

section Coboundary

variable {Z : Type*} [TopologicalSpace Z] {K : Type*} [Group K]

/-- The functor from the fundamental groupoid of `Z` to `SingleObj K` given by a function
`g : Z → K`: every morphism from `a` to `b` goes to `(g b)⁻¹ * g a`. -/
def coboundary (g : Z → K) : FundamentalGroupoid Z ⥤ SingleObj K where
  obj _ := SingleObj.star K
  map {a b} _ := (g b.as)⁻¹ * g a.as
  map_id a := by rw [inv_mul_cancel, SingleObj.id_as_one]
  map_comp {a b c} _ _ := by rw [SingleObj.comp_as_mul]; group

@[simp]
theorem coboundary_map (g : Z → K) {a b : FundamentalGroupoid Z} (p : a ⟶ b) :
    (coboundary g).map p = (g b.as)⁻¹ * g a.as :=
  rfl

theorem map_comp_coboundary {W : Type*} [TopologicalSpace W] (f : C(W, Z)) (g : Z → K) :
    map f ⋙ coboundary g = coboundary (g ∘ f) :=
  rfl

/-- **A functor which is trivial on loops is a coboundary.** If `Z` is path connected and the
functor `E : Π(Z) ⥤ SingleObj K` is trivial on the loops at `z₀`, then `E` is the coboundary of
`x ↦ E ⟦σ x⟧` for any choice of paths `σ x` from `x` to `z₀`. -/
theorem eq_coboundary_of_map_eq_one {z₀ : Z} (σ : ∀ x : Z, Path x z₀)
    (E : FundamentalGroupoid Z ⥤ SingleObj K)
    (hE : ∀ γ : mk z₀ ⟶ mk z₀, E.map γ = 1) :
    E = coboundary fun x ↦ E.map (X := mk x) (Y := mk z₀) ⟦σ x⟧ := by
  refine CategoryTheory.Functor.ext (fun _ ↦ rfl) fun a b p ↦ ?_
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, coboundary_map]
  let sa : a ⟶ mk z₀ := ⟦σ a.as⟧
  let sb : b ⟶ mk z₀ := ⟦σ b.as⟧
  have hp : p = sa ≫ (inv sa ≫ p ≫ sb) ≫ inv sb := by simp
  have h1 := hE (inv sa ≫ p ≫ sb)
  change E.map p = (E.map sb)⁻¹ * E.map sa
  conv_lhs => rw [hp]
  rw [E.map_comp, E.map_comp, h1, Functor.map_inv, SingleObj.inv_as_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, mul_one]

end Coboundary

section Conj

variable {W : Type*} [TopologicalSpace W] (w : W) (τ : ∀ x : W, Path w x)
  {K : Type*} [Group K] (ι : FundamentalGroup W w →* K)

/-- The functor from the fundamental groupoid of `W` to `SingleObj K` sending a morphism `p` from
`a` to `b` to `ι` of the loop `τ a ≫ p ≫ (τ b)⁻¹` at `w`, for chosen morphisms `τ x` from `w`. -/
noncomputable def conjFunctorOfHom (τ : ∀ x : W, mk w ⟶ mk x) : FundamentalGroupoid W ⥤ SingleObj K where
  obj _ := SingleObj.star K
  map {a b} p := ι (.of (τ a.as ≫ p ≫ Groupoid.inv (τ b.as)))
  map_id a := by
    change ι (.of (τ a.as ≫ 𝟙 _ ≫ Groupoid.inv (τ a.as))) = 1
    rw [Category.id_comp, Groupoid.comp_inv]
    exact ι.map_one
  map_comp {a b c} p q := by
    rw [SingleObj.comp_as_mul, ← map_mul]
    congr 1
    ext
    change τ a.as ≫ (p ≫ q) ≫ Groupoid.inv (τ c.as) =
      (τ a.as ≫ p ≫ Groupoid.inv (τ b.as)) ≫ τ b.as ≫ q ≫ Groupoid.inv (τ c.as)
    simp only [Category.assoc]
    rw [← Category.assoc (Groupoid.inv (τ b.as)) (τ b.as), Groupoid.inv_comp, Category.id_comp]

theorem conjFunctorOfHom_map (τ : ∀ x : W, mk w ⟶ mk x) {a b : FundamentalGroupoid W}
    (p : a ⟶ b) :
    (conjFunctorOfHom w ι τ).map p = ι (.of (τ a.as ≫ p ≫ Groupoid.inv (τ b.as))) :=
  rfl

/-- If `τ w` is the identity, the conjugation functor is `ι` on loops at `w`. -/
theorem conjFunctorOfHom_map_of_eq_id (τ : ∀ x : W, mk w ⟶ mk x) (hτ : τ w = 𝟙 _)
    (γ : FundamentalGroup W w) : (conjFunctorOfHom w ι τ).map γ.asHom = ι γ := by
  rw [conjFunctorOfHom_map]
  congr 1
  ext
  change τ w ≫ γ.asHom ≫ Groupoid.inv (τ w) = γ.asHom
  rw [hτ, Category.id_comp, Groupoid.inv_eq_inv, IsIso.inv_id, Category.comp_id]

/-- The conjugation functor for a choice of paths `τ x` from `w`. -/
noncomputable def conjFunctor : FundamentalGroupoid W ⥤ SingleObj K :=
  conjFunctorOfHom w ι fun x ↦ pathHom (τ x)

theorem conjFunctor_map {a b : FundamentalGroupoid W} (p : a ⟶ b) :
    (conjFunctor w τ ι).map p =
      ι (.of (pathHom (τ a.as) ≫ p ≫ Groupoid.inv (pathHom (τ b.as)))) :=
  rfl

/-- If `τ w` is the constant path, the conjugation functor is `ι` on loops at `w`. -/
theorem conjFunctor_map_of_refl (hτ : τ w = Path.refl w) (γ : FundamentalGroup W w) :
    (conjFunctor w τ ι).map γ.asHom = ι γ :=
  conjFunctorOfHom_map_of_eq_id w ι _ (by simp only [hτ]; rfl) γ

end Conj

section FunctorHom

variable {Z : Type*} [TopologicalSpace Z] {K : Type*} [Monoid K]

/-- The homomorphism `π₁(Z, z) →* K` underlying a functor `Π(Z) ⥤ SingleObj K`. -/
def functorHom (G : FundamentalGroupoid Z ⥤ SingleObj K) (z : Z) : FundamentalGroup Z z →* K where
  toFun γ := G.map γ.asHom
  map_one' := by
    change G.map (𝟙 _) = 1
    rw [G.map_id, SingleObj.id_as_one]
  map_mul' a b := by
    change G.map (b.asHom ≫ a.asHom) = _
    rw [G.map_comp, SingleObj.comp_as_mul]

@[simp]
theorem functorHom_apply (G : FundamentalGroupoid Z ⥤ SingleObj K) (z : Z)
    (γ : FundamentalGroup Z z) : functorHom G z γ = G.map γ.asHom :=
  rfl

end FunctorHom

section Glue

variable {Z : Type*} [TopologicalSpace Z] {A B : Set Z} (hCover : interior A ∪ interior B = univ)
  {D : Type*} [Category D]
  (FA : FundamentalGroupoid A ⥤ D) (FB : FundamentalGroupoid B ⥤ D)
  (h : map (ContinuousMap.inclusion inter_subset_left) ⋙ FA =
    map (ContinuousMap.inclusion inter_subset_right) ⋙ FB)

/-- The glued functor on the image of a path in `A`, for a target with a single object. -/
theorem glueTwo_map_left {K : Type*} [Monoid K] (FA : FundamentalGroupoid A ⥤ SingleObj K)
    (FB : FundamentalGroupoid B ⥤ SingleObj K)
    (h : map (ContinuousMap.inclusion inter_subset_left) ⋙ FA =
      map (ContinuousMap.inclusion inter_subset_right) ⋙ FB)
    {a b : FundamentalGroupoid A} (p : a ⟶ b) :
    (TauCeti.FundamentalGroupoid.glueTwo hCover FA FB h).map
      ((map (ContinuousMap.subtypeVal A)).map p) = FA.map p := by
  have := Functor.congr_hom
    (TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left hCover FA FB h) p
  simpa using this

/-- The glued functor on the image of a path in `B`, for a target with a single object. -/
theorem glueTwo_map_right {K : Type*} [Monoid K] (FA : FundamentalGroupoid A ⥤ SingleObj K)
    (FB : FundamentalGroupoid B ⥤ SingleObj K)
    (h : map (ContinuousMap.inclusion inter_subset_left) ⋙ FA =
      map (ContinuousMap.inclusion inter_subset_right) ⋙ FB)
    {a b : FundamentalGroupoid B} (p : a ⟶ b) :
    (TauCeti.FundamentalGroupoid.glueTwo hCover FA FB h).map
      ((map (ContinuousMap.subtypeVal B)).map p) = FB.map p := by
  have := Functor.congr_hom
    (TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_right hCover FA FB h) p
  simpa using this

end Glue

section Discrete

variable {T : Type*} [TopologicalSpace T] [DiscreteTopology T] {M : Type*} [Monoid M]

/-- In a discrete space every path is constant, so every morphism of the fundamental groupoid
is an `eqToHom`. -/
theorem exists_eq_eqToHom_of_discrete {a b : FundamentalGroupoid T} (p : a ⟶ b) :
    ∃ h : a = b, p = eqToHom h := by
  obtain ⟨q, rfl⟩ := Quotient.exists_rep p
  have hc : ∀ t, q t = a.as := fun t ↦ by
    have := (isPreconnected_univ (α := unitInterval)).constant (f := q) q.continuous.continuousOn
      (mem_univ t) (mem_univ 0)
    rw [this, q.source]
  have hab : a = b := by
    cases a; cases b
    simpa [q.target] using (hc 1).symm
  subst hab
  refine ⟨rfl, ?_⟩
  change (Path.Homotopic.Quotient.mk q : _) = Path.Homotopic.Quotient.mk (Path.refl a.as)
  congr 1
  ext t
  exact hc t

/-- Two functors out of the fundamental groupoid of a discrete space to `SingleObj M` agree. -/
theorem functor_eq_of_discrete (E E' : FundamentalGroupoid T ⥤ SingleObj M) : E = E' := by
  refine CategoryTheory.Functor.ext (fun _ ↦ rfl) fun a b p ↦ ?_
  obtain ⟨rfl, rfl⟩ := exists_eq_eqToHom_of_discrete p
  simp

end Discrete

section EqToHom

variable {W : Type*} [TopologicalSpace W] {Z : Type*} [TopologicalSpace Z] {w : W}

theorem map_pathHom_comp_eqToHom (j : C(W, Z)) (τ : ∀ x : W, Path w x) {u v : W}
    (huv : u = v) (h : (map j).obj (mk u) = (map j).obj (mk v)) :
    (map j).map (pathHom (τ u)) ≫ eqToHom h = (map j).map (pathHom (τ v)) := by
  subst huv
  rw [eqToHom_refl, Category.comp_id]

theorem map_pathHom_comp_eqToHom_comp_inv (j : C(W, Z)) (τ : ∀ x : W, Path w x) {u v : W}
    (huv : u = v) (h : (map j).obj (mk u) = (map j).obj (mk v)) :
    (map j).map (pathHom (τ u)) ≫ eqToHom h ≫ Groupoid.inv ((map j).map (pathHom (τ v))) =
      𝟙 _ := by
  subst huv
  rw [eqToHom_refl, Category.id_comp, Groupoid.comp_inv]

theorem pathHom_comp_eqToHom_comp_inv (τ : ∀ x : W, Path w x) {u v : W}
    (h : mk u = mk v) :
    pathHom (τ u) ≫ eqToHom h ≫ Groupoid.inv (pathHom (τ v)) = 𝟙 _ := by
  have huv : u = v := congrArg FundamentalGroupoid.as h
  subst huv
  rw [eqToHom_refl, Category.id_comp, Groupoid.comp_inv]

theorem eqToHom_comp_inv_map_pathHom (j : C(W, Z)) (τ : ∀ x : W, Path w x) {u v : W}
    (huv : u = v) (h : (map j).obj (mk u) = (map j).obj (mk v)) :
    eqToHom h ≫ Groupoid.inv ((map j).map (pathHom (τ v))) =
      Groupoid.inv ((map j).map (pathHom (τ u))) := by
  subst huv
  rw [eqToHom_refl, Category.id_comp]

/-- A functor to the one-object category of a group sends inverses to inverses. -/
theorem map_groupoidInv {C : Type*} [Groupoid C] {K : Type*} [Group K]
    (F : C ⥤ SingleObj K) {a b : C} (f : a ⟶ b) : F.map (Groupoid.inv f) = (F.map f)⁻¹ := by
  rw [Groupoid.inv_eq_inv, Functor.map_inv, SingleObj.inv_as_inv]

/-- A functor between groupoids sends `Groupoid.inv` to `Groupoid.inv`. -/
theorem functor_map_groupoidInv {C D : Type*} [Groupoid C] [Groupoid D] (F : C ⥤ D) {a b : C}
    (f : a ⟶ b) : F.map (Groupoid.inv f) = Groupoid.inv (F.map f) := by
  rw [Groupoid.inv_eq_inv, Groupoid.inv_eq_inv, Functor.map_inv]

theorem eqToHom_comp_eqToHom_self {C : Type*} [Category C] {a b : C} (p : a = b) (q : b = a) :
    eqToHom p ≫ eqToHom q = 𝟙 a := by
  simp

theorem groupoidInv_eqToHom {C : Type*} [Groupoid C] {a b : C} (p : a = b) :
    Groupoid.inv (eqToHom p) = eqToHom p.symm := by
  rw [Groupoid.inv_eq_inv, inv_eqToHom]

theorem map_pathHom_comp_eqToHom_assoc (j : C(W, Z)) (τ : ∀ x : W, Path w x) {u v : W}
    (huv : u = v) (h : (map j).obj (mk u) = (map j).obj (mk v)) {Y : FundamentalGroupoid Z}
    (f : (map j).obj (mk v) ⟶ Y) :
    (map j).map (pathHom (τ u)) ≫ eqToHom h ≫ f = (map j).map (pathHom (τ v)) ≫ f := by
  subst huv
  rw [eqToHom_refl, Category.id_comp]

/-- Conjugating an `eqToHom` by the images of paths from `w` to equal points is trivial. -/
theorem conj_eqToHom_eq_id (j : C(W, Z)) (τ : ∀ x : W, Path w x) {u v : W} (huv : u = v)
    {P Q : FundamentalGroupoid Z} (F : P ⟶ (map j).obj (mk u)) (hF : ∃ p, F = eqToHom p)
    (c : P ⟶ Q) (hc : ∃ r, c = eqToHom r) (F0 : Q ⟶ (map j).obj (mk v))
    (hF0 : ∃ q, F0 = eqToHom q) :
    (map j).map (pathHom (τ u)) ≫ Groupoid.inv F ≫ c ≫ F0 ≫
      Groupoid.inv ((map j).map (pathHom (τ v))) = 𝟙 _ := by
  obtain ⟨p, rfl⟩ := hF
  obtain ⟨r, rfl⟩ := hc
  obtain ⟨q, rfl⟩ := hF0
  subst huv
  rw [groupoidInv_eqToHom, eqToHom_trans_assoc, eqToHom_trans_assoc, eqToHom_refl,
    Category.id_comp, Groupoid.comp_inv]

/-- Conjugating `eqToHom ≫ c' ≫ eqToHom` by images of paths from `w`, transported to the
endpoints of `c'`. -/
theorem conj_eqToHom_eq (j : C(W, Z)) (τ : ∀ x : W, Path w x) {u v u' v' : W} (hu : u = u')
    (hv : v = v') {P Q : FundamentalGroupoid Z} (F : P ⟶ (map j).obj (mk u))
    (hF : ∃ p, F = eqToHom p) (c : P ⟶ Q) (c' : (map j).obj (mk u') ⟶ (map j).obj (mk v'))
    (hc : ∃ r s, c = eqToHom r ≫ c' ≫ eqToHom s) (F0 : Q ⟶ (map j).obj (mk v))
    (hF0 : ∃ q, F0 = eqToHom q) :
    (map j).map (pathHom (τ u)) ≫ Groupoid.inv F ≫ c ≫ F0 ≫
      Groupoid.inv ((map j).map (pathHom (τ v))) =
    (map j).map (pathHom (τ u')) ≫ c' ≫ Groupoid.inv ((map j).map (pathHom (τ v'))) := by
  obtain ⟨p, rfl⟩ := hF
  obtain ⟨r, s, rfl⟩ := hc
  obtain ⟨q, rfl⟩ := hF0
  subst hu hv
  simp only [groupoidInv_eqToHom, Category.assoc, eqToHom_trans_assoc, eqToHom_refl,
    Category.id_comp]

/-- A path which is pointwise equal to a constant is an `eqToHom`. -/
theorem pathHom_eq_eqToHom_of_forall_eq {u v : Z} (p : Path u v) (c : Z) (hp : ∀ t, p t = c) :
    pathHom p = eqToHom (congrArg mk ((p.source.symm.trans (hp 0)).trans
      ((hp 1).symm.trans p.target))) := by
  have hu : u = c := p.source.symm.trans (hp 0)
  have hv : v = c := p.target.symm.trans (hp 1)
  subst hu hv
  simp only [eqToHom_refl]
  change Path.Homotopic.Quotient.mk p = Path.Homotopic.Quotient.mk (Path.refl _)
  congr 1
  ext t
  exact hp t

end EqToHom

section Surjective

theorem conj_inv_eq_map {C D : Type*} [Groupoid C] [Groupoid D] (F : C ⥤ D) {w₀ ra rb : C}
    {a b : D} (Ip : a ⟶ b) (Ha : a ⟶ F.obj ra) (Hb : b ⟶ F.obj rb) (P : ra ⟶ rb)
    (Ta : w₀ ⟶ ra) (Tb : w₀ ⟶ rb) (hnat : Ip ≫ Hb = Ha ≫ F.map P) :
    (F.map Ta ≫ Groupoid.inv Ha) ≫ Ip ≫ Groupoid.inv (F.map Tb ≫ Groupoid.inv Hb) =
      F.map (Ta ≫ P ≫ Groupoid.inv Tb) := by
  have hP : F.map P = inv Ha ≫ Ip ≫ Hb := by rw [hnat]; simp
  simp [Groupoid.inv_eq_inv, hP]

variable {Z : Type*} [TopologicalSpace Z] {A B : Set Z} (hCover : interior A ∪ interior B = univ)
  {W : Type*} [TopologicalSpace W] (w : W) (τ : ∀ x : W, Path w x)
  {K : Type*} [Group K] (ι : FundamentalGroup W w →* K) (r : C(A, W)) (g : B → K)
  (hagree : map (ContinuousMap.inclusion inter_subset_left) ⋙ map r ⋙ conjFunctor w τ ι =
    map (ContinuousMap.inclusion inter_subset_right) ⋙ coboundary g)

/-- **The glued homomorphism is a left inverse up to conjugation.** Let `j : W → Z` be a map with
a homotopy `H` from the inclusion of `A` to `j ∘ r`, and `Φ : K →* π₁(Z, j w)` a homomorphism
with `Φ ∘ ι = j_*`. Let `τZ x` be morphisms from `j w` to every point, equal to
`j_*(τ (r a)) ≫ (H a)⁻¹` on `A`, and compatible with `Φ ∘ g` on `B` in the sense of `hB`. Then
`Φ` composed with the glued homomorphism is conjugation by `τZ (j w)`. -/
theorem map_functorHom_glueTwo (j : C(W, Z)) (Φ : K →* FundamentalGroup Z (j w))
    (hΦ : Φ.comp ι = FundamentalGroup.map j w)
    (H : (ContinuousMap.subtypeVal A).Homotopy (j.comp r))
    (τZ : ∀ x : Z, mk (j w) ⟶ mk x)
    (hτA : ∀ a : A, τZ a =
      (map j).map (pathHom (τ (r a))) ≫ Groupoid.inv (pathHom (H.evalAt a)))
    (hB : ∀ (a b : FundamentalGroupoid B) (p : a ⟶ b), Φ ((g b.as)⁻¹ * g a.as) =
      End.of (τZ a.as ≫ (map (ContinuousMap.subtypeVal B)).map p ≫ Groupoid.inv (τZ b.as)))
    (γ : FundamentalGroup Z (j w)) :
    Φ (functorHom (TauCeti.FundamentalGroupoid.glueTwo hCover (map r ⋙ conjFunctor w τ ι)
      (coboundary g) hagree) (j w) γ) =
      End.of (τZ (j w) ≫ γ.asHom ≫ Groupoid.inv (τZ (j w))) := by
  set G := TauCeti.FundamentalGroupoid.glueTwo hCover (map r ⋙ conjFunctor w τ ι)
    (coboundary g) hagree
  let P := SingleObj.mapHom K (FundamentalGroup Z (j w)) Φ
  let Conj : FundamentalGroupoid Z ⥤ SingleObj (FundamentalGroup Z (j w)) :=
    conjFunctorOfHom (j w) (MonoidHom.id _) τZ
  have h' : map (ContinuousMap.inclusion inter_subset_left) ⋙ (map r ⋙ conjFunctor w τ ι) ⋙ P =
      map (ContinuousMap.inclusion inter_subset_right) ⋙ coboundary g ⋙ P := by
    rw [← Functor.assoc, hagree, Functor.assoc]
  have hG : G ⋙ P = TauCeti.FundamentalGroupoid.glueTwo hCover _ _ h' :=
    TauCeti.FundamentalGroupoid.eq_glueTwo hCover _ _ h'
      (by rw [← Functor.assoc, TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left])
      (by rw [← Functor.assoc, TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_right])
  have hConj : Conj = TauCeti.FundamentalGroupoid.glueTwo hCover _ _ h' := by
    refine TauCeti.FundamentalGroupoid.eq_glueTwo hCover _ _ h' ?_ ?_
    · refine CategoryTheory.Functor.ext (fun _ ↦ rfl) fun a b p ↦ ?_
      simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map]
      -- Naturality of the homotopy from the inclusion of `A` to `j ∘ r`.
      have hnat : (map (ContinuousMap.subtypeVal A)).map p ≫ pathHom (H.evalAt b.as) =
          pathHom (H.evalAt a.as) ≫ (map j).map ((map r).map p) := by
        have h1 := (FundamentalGroupoidFunctor.homotopicMapsNatIso H).naturality p
        have hjr : (map (j.comp r)).map p = (map j).map ((map r).map p) := by
          obtain ⟨q, rfl⟩ := Quotient.exists_rep p
          rfl
        exact h1.trans (congrArg ((FundamentalGroupoidFunctor.homotopicMapsNatIso H).app a ≫ ·)
          hjr)
      change End.of (τZ a.as ≫ (map (ContinuousMap.subtypeVal A)).map p ≫
          Groupoid.inv (τZ b.as)) =
        (Φ.comp ι) (End.of (pathHom (τ (r a.as)) ≫ (map r).map p ≫
          Groupoid.inv (pathHom (τ (r b.as)))))
      rw [hΦ]
      ext
      change τZ a.as ≫ (map (ContinuousMap.subtypeVal A)).map p ≫ Groupoid.inv (τZ b.as) =
        (map j).map (pathHom (τ (r a.as)) ≫ (map r).map p ≫
          Groupoid.inv (pathHom (τ (r b.as))))
      rw [hτA a.as, hτA b.as]
      exact conj_inv_eq_map (map j) _ _ _ _ _ _ hnat
    · refine CategoryTheory.Functor.ext (fun _ ↦ rfl) fun a b p ↦ ?_
      simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map]
      exact (hB a b p).symm
  have := Functor.congr_hom (hG.trans hConj.symm) γ.asHom
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map] at this
  exact this

end Surjective

end FundamentalGroupoid
