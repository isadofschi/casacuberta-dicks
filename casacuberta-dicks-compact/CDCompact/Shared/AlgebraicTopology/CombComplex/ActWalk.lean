/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# The action of `G` on the free groupoid of a combinatorial complex

`K.actGMap g` is the graph map `v ↦ g • v`, `e ↦ g • e`. Its functor sends the morphism of a walk
`l` to the morphism of the translated walk `g • l` (`actGMap_Fm_wh`).

Also: translating walks (`isWalk_smul`, `walkEnd_smul`, `ExpData.map_comp_smul`), the action
`walkAct` of `G` on edge walks, and `Comb.exists_equivariant_section` (equivariant choices from
orbit representatives).
-/

open CategoryTheory

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- The action of `g` on the graph, as a map of free groupoids. -/
noncomputable def actGMap (g : G) : GMap K K where
  fV v := g • v
  fE e := eqToHom (congrArg (vtx K) (K.smul_src g e).symm) ≫ edgeHom K (g • e) ≫
    eqToHom (congrArg (vtx K) (K.smul_tgt g e))

variable {K}

/-! ### Translating walks -/

lemma isWalk_smul (K : CombComplex G) (g : G) (x : K.V) (l : List (K.E × Bool))
    (h : IsWalk K.src K.tgt x l) : IsWalk K.src K.tgt (g • x) (l.map (mapStep (g • ·))) :=
  (isWalk_map (fun v => g • v) (fun e => g • e) (K.smul_src g) (K.smul_tgt g)
    (MulAction.injective g) x l).mpr h

lemma walkEnd_smul (K : CombComplex G) (g : G) (x : K.V) (l : List (K.E × Bool)) :
    walkEnd K.src K.tgt (g • x) (l.map (mapStep (g • ·))) = g • walkEnd K.src K.tgt x l :=
  walkEnd_map (fun v => g • v) (fun e => g • e) (K.smul_src g) (K.smul_tgt g) x l

namespace ExpData

lemma map_comp_smul (a b : G) (l : List (K.E × Bool)) :
    (l.map (mapStep (b • ·))).map (mapStep (a • ·)) = l.map (mapStep ((a * b) • ·)) := by
  rw [List.map_map]
  congr 1
  funext p
  simp [mapStep, mul_smul]

end ExpData

lemma wh_x_congr {x x' : K.V} (hx : x = x') (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l)
    (h' : IsWalk K.src K.tgt x' l) (y : K.V) (hy : walkEnd K.src K.tgt x l = y)
    (hy' : walkEnd K.src K.tgt x' l = y) :
    K.wh x l h y hy = eqToHom (congrArg (vtx K) hx) ≫ K.wh x' l h' y hy' := by
  subst hx; simp

lemma wh_cons' (p : K.E × Bool) (l : List (K.E × Bool)) (x : K.V) (hx : stStart K.src K.tgt p = x)
    (h : IsWalk K.src K.tgt x (p :: l)) (y : K.V) (hy : walkEnd K.src K.tgt x (p :: l) = y) :
    K.wh x (p :: l) h y hy = eqToHom (congrArg (vtx K) hx.symm) ≫ stepHom K p ≫
      K.wh (stEnd K.src K.tgt p) l h.2 y hy := by
  subst hx
  rw [wh_cons]
  simp

private lemma inv_chain {D : Type*} [Groupoid D] {a b c d : D} (m : b ⟶ c) (h1 : b = a)
    (h2 : d = c) (h1' : a = b) (h2' : c = d) :
    inv (eqToHom h1) ≫ m ≫ inv (eqToHom h2) = eqToHom h1' ≫ m ≫ eqToHom h2' := by
  subst h1 h2; simp

lemma actGMap_Fm_step (g : G) (p : K.E × Bool) :
    (K.actGMap g).Fm (stepHom K p) =
      eqToHom (congrArg (vtx K) (stStart_map (fun v => g • v) (fun e => g • e) (K.smul_src g)
        (K.smul_tgt g) p).symm) ≫ stepHom K (mapStep (g • ·) p) ≫
      eqToHom (congrArg (vtx K) (stEnd_map (fun v => g • v) (fun e => g • e) (K.smul_src g)
        (K.smul_tgt g) p)) := by
  rcases p with ⟨e, b⟩
  cases b
  · rw [GMap.Fm_step_false]
    show Groupoid.inv (eqToHom _ ≫ edgeHom K (g • e) ≫ eqToHom _) =
      eqToHom _ ≫ Groupoid.inv (edgeHom K (g • e)) ≫ eqToHom _
    simp only [Groupoid.inv_eq_inv, IsIso.inv_comp, Category.assoc]
    exact inv_chain _ _ _ _ _
  · rw [GMap.Fm_step_true]
    rfl

private lemma final_step {a P : Quiver.FreeGroupoid K.V} {x1 x2 y : K.V} (hx : x1 = x2)
    (S : P ⟶ vtx K x1) (ha ha' : a = P) (hb : vtx K x1 = vtx K x2) (L : List (K.E × Bool))
    (h1 : IsWalk K.src K.tgt x1 L) (h2 : IsWalk K.src K.tgt x2 L)
    (hy1 : walkEnd K.src K.tgt x1 L = y) (hy2 : walkEnd K.src K.tgt x2 L = y) :
    (eqToHom ha ≫ S ≫ eqToHom hb) ≫ K.wh x2 L h2 y hy2 = eqToHom ha' ≫ S ≫ K.wh x1 L h1 y hy1 := by
  subst hx; simp

/-- **The action on walks.** -/
lemma actGMap_Fm_wh (g : G) (l : List (K.E × Bool)) : ∀ (x : K.V) (h : IsWalk K.src K.tgt x l)
    (y : K.V) (hy : walkEnd K.src K.tgt x l = y),
    (K.actGMap g).Fm (K.wh x l h y hy) =
      K.wh (g • x) (l.map (mapStep (g • ·))) (isWalk_smul K g x l h) (g • y)
        (by rw [walkEnd_smul, hy]) := by
  induction l with
  | nil =>
    intro x h y hy
    subst hy
    simp only [wh, walkHom, eqToHom_refl, Category.comp_id]
    show (K.actGMap g).Fm (𝟙 (vtx K x)) = 𝟙 _ ≫ eqToHom _
    rw [GMap.Fm_id]
    simp
  | cons p l ih =>
    intro x h y hy
    have h1 : stStart K.src K.tgt p = x := h.1
    subst h1
    rw [wh_cons, GMap.Fm_comp, actGMap_Fm_step, ih (stEnd K.src K.tgt p) h.2 y hy]
    refine Eq.trans ?_ (wh_cons' (mapStep (g • ·) p) (l.map (mapStep (g • ·))) (g • stStart K.src K.tgt p)
      (stStart_map (fun v => g • v) (fun e => g • e) (K.smul_src g) (K.smul_tgt g) p)
      (isWalk_smul K g _ (p :: l) h) (g • y) (by rw [← hy]; exact walkEnd_smul K g _ (p :: l))).symm
    exact final_step (stEnd_map (fun v => g • v) (fun e => g • e) (K.smul_src g)
      (K.smul_tgt g) p) _ _ _ _ _ _ _ _ _

/-- The action of `G` on edge walks. -/
@[reducible] def walkAct : MulAction G (List (K.E × Bool)) where
  smul g l := l.map (mapStep (g • ·))
  one_smul l := by
    show l.map (mapStep ((1 : G) • ·)) = l
    conv_rhs => rw [← List.map_id l]
    exact List.map_congr_left fun p _ => by simp [mapStep]
  mul_smul g h l := (ExpData.map_comp_smul g h l).symm

end CDCompact.Comb.CombComplex

namespace CDCompact.Comb

open MulAction

/-- **Equivariant sections.** If `Q` is equivariant and every `a` has a `G_a`-fixed solution, there
is an equivariant choice of solutions. -/
theorem exists_equivariant_section {G α β : Type*} [Group G] [MulAction G α] [MulAction G β]
    (Q : α → β → Prop) (hQ : ∀ (g : G) a b, Q a b → Q (g • a) (g • b))
    (hex : ∀ a, ∃ b, Q a b ∧ ∀ g ∈ stabilizer G a, g • b = b) :
    ∃ f : α → β, (∀ a, Q a (f a)) ∧ ∀ (g : G) a, f (g • a) = g • f a := by
  classical
  choose b hb hbfix using hex
  let r : α → α := fun a => (Quotient.mk (orbitRel G α) a).out
  have hr : ∀ a, ∃ g : G, g • r a = a := fun a => by
    have h := Quotient.mk_out (s := orbitRel G α) a
    obtain ⟨g, hg⟩ := (orbitRel_apply.mp h)
    refine ⟨g⁻¹, ?_⟩
    have hg' : g • a = r a := hg
    rw [← hg', inv_smul_smul]
  choose k hk using hr
  have hrg : ∀ (g : G) a, r (g • a) = r a := fun g a =>
    congrArg Quotient.out (Quotient.sound (orbitRel_apply.mpr (mem_orbit_iff.mpr ⟨g, rfl⟩)) :
      Quotient.mk (orbitRel G α) (g • a) = Quotient.mk _ a)
  have wd : ∀ a (g g' : G), g • r a = g' • r a → g • b (r a) = g' • b (r a) := by
    intro a g g' h
    have hst : g'⁻¹ * g ∈ stabilizer G (r a) := by
      rw [mem_stabilizer_iff, mul_smul, h, inv_smul_smul]
    have := hbfix _ _ hst
    rw [mul_smul, inv_smul_eq_iff] at this
    exact this
  refine ⟨fun a => k a • b (r a), fun a => ?_, fun g a => ?_⟩
  · have := hQ (k a) _ _ (hb (r a))
    rwa [hk a] at this
  · show k (g • a) • b (r (g • a)) = g • k a • b (r a)
    have e1 := hk (g • a)
    rw [hrg] at e1 ⊢
    rw [← mul_smul]
    exact wd a _ _ (by rw [e1, mul_smul, hk a])

end CDCompact.Comb
