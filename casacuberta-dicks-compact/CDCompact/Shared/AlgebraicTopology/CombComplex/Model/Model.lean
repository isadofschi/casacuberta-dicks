/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.GraphNatural
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.TwoCells
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkRep
import CDCompact.Shared.AlgebraicTopology.CombComplex.ActWalk
import CDCompact.Shared.AlgebraicTopology.CombComplex.Tether
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.Conj
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import CDCompact.Shared.AlgebraicTopology.Smith.Reorient

/-!
# The combinatorial model of a `G`-CW complex: the graph part

`EqCW G C` packages an action of `G` on a CW complex `C` by cellular maps whose characteristic
maps are equivariant, `g ∘ map n e = map n (g • e)`. The reoriented structure of an admissible
action has this property (`Smith.smul_psi`).

From it we build the `G`-graph `M₁` (vertices the `0`-cells, edges the `1`-cells, no `2`-cells)
and the graph functor `Ψ₁ : Π(X¹) ⥤ FreeGroupoid M₁` with `Ψ₁(edge path of e) = edge e`.
`Ψ₁` is `G`-equivariant (`Model.Ψ₁_equivariant`). The proof combines `Graph.Ψ_natural` and
`Graph.Ψ_comp`.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory

noncomputable section

namespace CDCompact.Bridge

open Graph

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- An action by cellular maps with equivariant characteristic maps. -/
structure EqCW (G : Type) [Group G] (C : Set X) [CWComplex C] [MulAction G C] where
  /-- The action on the cells of each dimension. -/
  act : ∀ n, MulAction G (cell C n)
  /-- The action is by continuous maps. -/
  cont : ∀ g : G, Continuous fun x : C => g • x
  /-- Equivariance of the characteristic maps. -/
  smul_map : ∀ (g : G) (n : ℕ) (e : cell C n) (y : Fin n → ℝ) (hy : y ∈ closedBall 0 1),
    ((g • (⟨map n e y, Smith.map_mem_complex e hy⟩ : C) : C) : X) = map n ((act n).smul g e) y

namespace EqCW

variable {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C] (Q : EqCW G C)

/-- The action on cells. -/
def sm (g : G) {n : ℕ} (e : cell C n) : cell C n := (Q.act n).smul g e

include Q in
lemma smul_mem_skeletonLT (g : G) {k : ℕ∞} {x : C} (hx : (x : X) ∈ skeletonLT C k) :
    ((g • x : C) : X) ∈ skeletonLT C k := by
  obtain ⟨m, hm, j, y, hy, hxy⟩ := CWComplex.mem_skeletonLT_iff.mp hx
  have hx' : x = ⟨map m j y, Smith.map_mem_complex j (ball_subset_closedBall hy)⟩ :=
    Subtype.ext hxy.symm
  rw [hx', Q.smul_map g m j y (ball_subset_closedBall hy)]
  exact CWComplex.mem_skeletonLT_iff.mpr ⟨m, hm, Q.sm g j, y, hy, rfl⟩

/-- The action on a skeleton. -/
def onSkel (g : G) (k : ℕ∞) :
    C(↥(skeletonLT C k : Set X), ↥(skeletonLT C k : Set X)) :=
  ⟨fun x => ⟨(g • (⟨x, (skeletonLT C k).subset_complex x.2⟩ : C) : C),
      Q.smul_mem_skeletonLT g x.2⟩,
    ((continuous_subtype_val.comp ((Q.cont g).comp
      (continuous_subtype_val.subtype_mk _))).subtype_mk _)⟩

lemma onSkel_apply (g : G) (k : ℕ∞) (x : ↥(skeletonLT C k : Set X)) :
    ((Q.onSkel g k x : ↥(skeletonLT C k : Set X)) : X) =
      ((g • (⟨x, (skeletonLT C k).subset_complex x.2⟩ : C) : C) : X) := rfl

end EqCW

namespace Model

variable {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C] (Q : EqCW G C)

/-- The vertex of a point of the `0`-skeleton. -/
def vOf (p : P0 C) : cell C 0 := (TauCeti.zeroCellEquiv C).symm p

lemma vOf_smul (g : G) (p : P0 C) :
    vOf (Q.onSkel g ((1 : ℕ) : ℕ∞) p) = Q.sm g (vOf p) := by
  apply (TauCeti.zeroCellEquiv C).injective
  rw [vOf, Equiv.apply_symm_apply]
  apply Subtype.ext
  rw [EqCW.onSkel_apply, TauCeti.zeroCellEquiv_apply]
  have hp : p = TauCeti.zeroCellEquiv C (vOf p) := by rw [vOf, Equiv.apply_symm_apply]
  conv_lhs => rw [hp]
  exact Q.smul_map g 0 (vOf p) ![] (by simp)

lemma endP_smul (g : G) (e : cell C 1) (b : Bool) :
    Q.onSkel g ((1 : ℕ) : ℕ∞) (endP e b) = endP (Q.sm g e) b := by
  apply Subtype.ext
  rw [EqCW.onSkel_apply]
  exact Q.smul_map g 1 e (pt b) (mem_closedBall_zero_iff.mpr (norm_pt b).le)

/-- **The `1`-skeleton as a combinatorial `G`-complex without `2`-cells.** -/
def M₁ : Comb.CombComplex G where
  V := cell C 0
  E := cell C 1
  F := PEmpty
  actV := Q.act 0
  actE := Q.act 1
  actF := { smul := fun _ x => x, one_smul := fun _ => rfl, mul_smul := fun _ _ _ => rfl }
  src e := vOf (endP e false)
  tgt e := vOf (endP e true)
  smul_src g e := by
    show vOf (endP (Q.sm g e) false) = Q.sm g (vOf (endP e false))
    rw [← endP_smul Q, vOf_smul]
  smul_tgt g e := by
    show vOf (endP (Q.sm g e) true) = Q.sm g (vOf (endP e true))
    rw [← endP_smul Q, vOf_smul]
  base x := x.elim
  walk x := x.elim
  isWalk x := x.elim
  closed x := x.elim
  smul_base _ x := x.elim
  smul_walk _ x := x.elim

/-- The vertex objects. -/
def vt (p : P0 C) : Quiver.FreeGroupoid (M₁ Q).V := Comb.CombComplex.vtx (M₁ Q) (vOf p)

/-- **The graph functor of `C`** into the free groupoid of its `1`-skeleton. -/
def Ψ₁ : FundamentalGroupoid (Y C) ⥤ Quiver.FreeGroupoid (M₁ Q).V :=
  Ψ (vt Q) fun e => Comb.CombComplex.edgeHom (M₁ Q) e

/-- The action on the `1`-skeleton. -/
def hY (g : G) : C(Y C, Y C) := Q.onSkel g ((1 + 1 : ℕ) : ℕ∞)

/-- The action on the vertices. -/
def τ (g : G) : P0 C → P0 C := Q.onSkel g ((1 : ℕ) : ℕ∞)

lemma h0 (g : G) (x : Y C) (hx : (x : X) ∈ P0 C) :
    ((hY Q g x : Y C) : X) = (τ Q g ⟨x, hx⟩ : X) := rfl

lemma h1 (g : G) (e : cell C 1) {y : Fin 1 → ℝ} (hy : ‖y‖ ≤ 1) :
    ((hY Q g (eY e hy) : Y C) : X) = map 1 (Q.sm g e) y :=
  Q.smul_map g 1 e y (mem_closedBall_zero_iff.mpr hy)

/-- The action of `g` on the free groupoid of `M₁`. -/
abbrev smulGMap (g : G) : Comb.CombComplex.GMap (M₁ Q) (M₁ Q) := (M₁ Q).actGMap g

omit [T2Space X] in
private lemma chainE {D : Type} [Groupoid D] {a b c d a' d' : D} (m : b ⟶ c) (h1 : a = b)
    (h2 : c = d) (h3 : a = a') (h4 : a' = b) (h5 : c = d') (h6 : d' = d) :
    eqToHom h1 ≫ m ≫ eqToHom h2 = eqToHom h3 ≫ (eqToHom h4 ≫ m ≫ eqToHom h5) ≫ eqToHom h6 := by
  subst h1 h2 h3 h5
  simp

/-- **`Ψ₁` is `G`-equivariant.** -/
theorem Ψ₁_equivariant (g : G) :
    FundamentalGroupoid.map (hY Q g) ⋙ Ψ₁ Q = Ψ₁ Q ⋙ (smulGMap Q g).F := by
  refine (Ψ_natural (hY Q g) (Q.sm g) (τ Q g) (h0 Q g) (fun e _ hy => h1 Q g e hy) (vt Q)
    (fun e => Comb.CombComplex.edgeHom (M₁ Q) e)).trans (Eq.trans ?_ (Ψ_comp _ _ _).symm)
  refine Ψ_congr (fun p => congrArg (Comb.CombComplex.vtx (M₁ Q)) (vOf_smul Q g p)) fun e => ?_
  simp only [edT, Function.comp_apply]
  erw [Comb.CombComplex.GMap.F_edge]
  exact chainE _ _ _ _ _ _ _

/-! ### The attaching loops -/

open Punctured TwoCells

open Classical in
/-- The vertex carrying the object of a point. -/
def objP (x : Y C) : P0 C := if h : x ∈ W C then endP (edgeOf h) (side h) else ⟨x, not_not.mp h⟩

lemma obj_eq_objP {D : Type} [Groupoid D] (vt' : P0 C → D) (x : Y C) :
    obj vt' x = vt' (objP x) := by
  unfold obj objP
  split <;> rfl

lemma objP_fixed (g : G) (x : Y C) (hx : hY Q g x = x) :
    Q.sm g (vOf (objP x)) = vOf (objP x) := by
  have := obj_h (hY Q g) (Q.sm g) (τ Q g) (h0 Q g) (fun e _ hy => h1 Q g e hy) (vt Q) x
  rw [hx, obj_eq_objP, obj_eq_objP] at this
  exact (Comb.CombComplex.vtx_injective (this.trans
    (congrArg (Comb.CombComplex.vtx (M₁ Q)) (vOf_smul Q g (objP x))))).symm

/-- The attaching loop of the `2`-cell `f`, in the `1`-skeleton. -/
def αpath (f : cell C 2) : Path (g f x0') (g f x0') :=
  ((Complex.sphereLoop 0 half_pos).map
    (starConvex_V.sphereHomotopyEquiv half_pos sphere_subset_V).toFun.continuous).map
      (g f).continuous

lemma map_gen (f : cell C 2) :
    (FundamentalGroupoid.map (g f)).map gen.asHom =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)) := rfl

omit [MulAction G ↑C] in
lemma kill_of_path {Γ : Type} [Group Γ] (F : FundamentalGroupoid (Y C) ⥤ SingleObj Γ)
    (h : ∀ f : cell C 2,
      F.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))) = 1)
    (f : cell C 2) : F.map ((FundamentalGroupoid.map (g f)).map gen.asHom) = 𝟙 _ :=
  ((congrArg F.map (map_gen f)).trans (h f)).trans (SingleObj.id_as_one _ _).symm

lemma αpath_apply (f : cell C 2) (t : unitInterval) :
    ∃ y : Fin 2 → ℝ, ∃ hy : y ∈ closedBall 0 1, ((αpath f t : Y C) : X) = map 2 f y :=
  ⟨_, mem_closedBall_zero_iff.mpr (norm_ν (L_symm_ne_zero _)).le, rfl⟩

lemma hY_αpath (h : G) (f : cell C 2) (hf : Q.sm h f = f) (t : unitInterval) :
    hY Q h (αpath f t) = αpath f t := by
  obtain ⟨y, hy, hxy⟩ := αpath_apply f t
  apply Subtype.ext
  have e : (⟨(αpath f t : X), (skeletonLT C _).subset_complex (αpath f t).2⟩ : C) =
      ⟨map 2 f y, Smith.map_mem_complex f hy⟩ := Subtype.ext hxy
  show ((h • (⟨(αpath f t : X), _⟩ : C) : C) : X) = _
  rw [e, Q.smul_map h 2 f y hy, hxy]
  exact congrArg (fun c => map 2 c y) hf

/-- The edges fixed by the stabilizer of the `2`-cell `f`. -/
def fixE (f : cell C 2) : Set (cell C 1) := {e | ∀ h : G, Q.sm h f = f → Q.sm h e = e}

lemma mem_fixE (f : cell C 2) (e : cell C 1) (t : unitInterval)
    (ht : ((αpath f t : Y C) : X) ∈ openCell 1 e) : e ∈ fixE Q f := by
  intro h hf
  obtain ⟨y', hy', hxy'⟩ := ht
  have hfix := hY_αpath Q h f hf t
  have hmem : ((hY Q h (αpath f t) : Y C) : X) ∈ openCell 1 (Q.sm h e) := by
    have e1 : (⟨(αpath f t : X), (skeletonLT C _).subset_complex (αpath f t).2⟩ : C) =
        ⟨map 1 e y', Smith.map_mem_complex e (ball_subset_closedBall hy')⟩ := Subtype.ext hxy'.symm
    show ((h • (⟨(αpath f t : X), _⟩ : C) : C) : X) ∈ _
    rw [e1, Q.smul_map h 1 e y' (ball_subset_closedBall hy')]
    exact ⟨y', hy', rfl⟩
  rw [hfix] at hmem
  have := eq_of_not_disjoint_openCell (C := C) (n := 1) (m := 1) (j := Q.sm h e) (i := e)
    (Set.not_disjoint_iff.mpr ⟨_, hmem, ⟨y', hy', hxy'⟩⟩)
  simpa using this

/-- **The attaching loop is a walk in edges fixed by the stabilizer.** -/
lemma walkRep_αpath (f : cell C 2) :
    (M₁ Q).WalkRep (fixE Q f) ((Ψ₁ Q).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))) :=
  Ψ_map_mem (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e)
    (fun {a b} m => (M₁ Q).WalkRep (fixE Q f) m)
    (fun _ _ h₁ h₂ => Comb.CombComplex.walkRep_comp _ h₁ h₂)
    (fun _ h => Comb.CombComplex.walkRep_inv _ h)
    (fun h => Comb.CombComplex.walkRep_eqToHom _ h) (αpath f)
    (fun e ⟨t, ht⟩ => Comb.CombComplex.walkRep_edge _ (mem_fixE Q f e t ht))

/-! ### The equivariant choice of the attaching walks -/

/-- The base point of the attaching loop. -/
abbrev p0 (f : cell C 2) : Y C := g f x0'

/-- `bl` is a closed walk representing `Ψ₁` of the attaching loop of `f`. -/
def Rep (f : cell C 2) (bl : cell C 0 × List (cell C 1 × Bool)) : Prop :=
  ∃ (hx : (Ψ₁ Q).obj (FundamentalGroupoid.mk (p0 f)) = Comb.CombComplex.vtx (M₁ Q) bl.1)
    (hl : Comb.IsWalk (M₁ Q).src (M₁ Q).tgt bl.1 bl.2)
    (hend : Comb.walkEnd (M₁ Q).src (M₁ Q).tgt bl.1 bl.2 = bl.1),
    (Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))) =
      eqToHom hx ≫ (M₁ Q).wh bl.1 bl.2 hl bl.1 hend ≫ eqToHom hx.symm

omit [T2Space X] in
lemma map_eq_of_pointwise' {T : Type*} [TopologicalSpace T] {D : Type*} [Category D]
    (F : FundamentalGroupoid T ⥤ D) {a b a' b' : T} (p : Path a b) (q : Path a' b')
    (h : ∀ t, p t = q t) :
    F.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)) =
      eqToHom (by rw [show a = a' by simpa using h 0]) ≫
        F.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk q)) ≫
          eqToHom (by rw [show b = b' by simpa using h 1]) := by
  have ha : a = a' := by simpa using h 0
  have hb : b = b' := by simpa using h 1
  subst ha hb
  have : p = q := Path.ext (funext h)
  subst this
  simp

lemma αpath_smul (g₀ : G) (f : cell C 2) (t : unitInterval) :
    αpath (Q.sm g₀ f) t = hY Q g₀ (αpath f t) := by
  apply Subtype.ext
  exact (Q.smul_map g₀ 2 f _ (mem_closedBall_zero_iff.mpr (norm_ν (L_symm_ne_zero _)).le)).symm

lemma p0_smul (g₀ : G) (f : cell C 2) : p0 (Q.sm g₀ f) = hY Q g₀ (p0 f) := by
  have := αpath_smul Q g₀ f 0
  rwa [Path.source, Path.source] at this

lemma Ψ₁_obj_smul (g₀ : G) (y : Y C) :
    (Ψ₁ Q).obj (FundamentalGroupoid.mk (hY Q g₀ y)) =
      (smulGMap Q g₀).F.obj ((Ψ₁ Q).obj (FundamentalGroupoid.mk y)) :=
  Functor.congr_obj (Ψ₁_equivariant Q g₀) (FundamentalGroupoid.mk y)

omit [T2Space X] in
private lemma chainF {D D' : Type*} [Category D] [Category D'] (F : D ⥤ D') {p q r r' : D}
    {a b c d : D'} (W : F.obj q ⟶ F.obj r) (hA : a = b) (hD : b = F.obj p) (hx : p = q)
    (hE : r = r') (hH : F.obj r' = c) (hB : c = d) (ho : a = F.obj q) (hC : F.obj r = d) :
    eqToHom hA ≫ (eqToHom hD ≫ (F.map (eqToHom hx) ≫ W ≫ F.map (eqToHom hE)) ≫ eqToHom hH) ≫
      eqToHom hB = eqToHom ho ≫ W ≫ eqToHom hC := by
  subst hx hE hA hD hB hH
  simp

lemma rep_smul (g₀ : G) (f : cell C 2) (bl : cell C 0 × List (cell C 1 × Bool))
    (h : Rep Q f bl) :
    Rep Q (Q.sm g₀ f) (Q.sm g₀ bl.1, bl.2.map (Comb.mapStep (Q.sm g₀))) := by
  obtain ⟨hx, hl, hend, heq⟩ := h
  have hobj : (Ψ₁ Q).obj (FundamentalGroupoid.mk (p0 (Q.sm g₀ f))) =
      Comb.CombComplex.vtx (M₁ Q) (Q.sm g₀ bl.1) := by
    rw [p0_smul, Ψ₁_obj_smul, hx]
    rfl
  refine ⟨hobj, Comb.CombComplex.isWalk_smul (M₁ Q) g₀ _ _ hl,
    (Comb.CombComplex.walkEnd_smul (M₁ Q) g₀ bl.1 bl.2).trans
      (congrArg (fun v => g₀ • v) hend), ?_⟩
  have h1 := map_eq_of_pointwise' (Ψ₁ Q) (αpath (Q.sm g₀ f))
    ((αpath f).map (hY Q g₀).continuous) (αpath_smul Q g₀ f)
  have h2 := Functor.congr_hom (Ψ₁_equivariant Q g₀)
    (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))
  have h3 : (smulGMap Q g₀).F.map ((M₁ Q).wh bl.1 bl.2 hl bl.1 hend) =
      (M₁ Q).wh (Q.sm g₀ bl.1) (bl.2.map (Comb.mapStep (Q.sm g₀)))
        (Comb.CombComplex.isWalk_smul (M₁ Q) g₀ _ _ hl) (Q.sm g₀ bl.1)
        ((Comb.CombComplex.walkEnd_smul (M₁ Q) g₀ bl.1 bl.2).trans
          (congrArg (fun v => g₀ • v) hend)) :=
    Comb.CombComplex.actGMap_Fm_wh (K := M₁ Q) g₀ bl.2 bl.1 hl bl.1 hend
  rw [Functor.comp_map, Functor.comp_map, heq, Functor.map_comp, Functor.map_comp, h3] at h2
  have h2' : (Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      ((αpath f).map (hY Q g₀).continuous))) = _ := h2
  rw [h1, h2']
  exact chainF (smulGMap Q g₀).F _ _ _ _ _ _ _ _ _

lemma exists_rep_fixed (f : cell C 2) :
    ∃ bl, Rep Q f bl ∧ ∀ h : G, Q.sm h f = f →
      (Q.sm h bl.1, bl.2.map (Comb.mapStep (Q.sm h))) = bl := by
  obtain ⟨x, y, hx, hy, l, hl, he, hS, heq⟩ := walkRep_αpath Q f
  have hyx : y = x := Comb.CombComplex.vtx_injective (hy.trans hx)
  subst hyx
  refine ⟨(y, l), ⟨hx, hl, he, heq⟩, fun h hf => ?_⟩
  have hp0 : hY Q h (p0 f) = p0 f := by
    have := hY_αpath Q h f hf 0
    rwa [Path.source] at this
  have hxv : y = vOf (objP (p0 f)) := by
    apply Comb.CombComplex.vtx_injective
    rw [← hx]
    exact (Ψ_obj (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e) (p0 f)).trans
      (obj_eq_objP _ _)
  refine Prod.ext ?_ ?_
  · show Q.sm h y = y
    rw [hxv]
    exact objP_fixed Q h (p0 f) hp0
  · show l.map (Comb.mapStep (Q.sm h)) = l
    conv_rhs => rw [← List.map_id l]
    refine List.map_congr_left fun p hp => ?_
    rcases p with ⟨e, b⟩
    show (Q.sm h e, b) = (e, b)
    rw [hS (e, b) hp h hf]

/-- The equivariant choice of attaching walks. -/
lemma exists_section : ∃ sec : cell C 2 → cell C 0 × List (cell C 1 × Bool),
    (∀ f, Rep Q f (sec f)) ∧ ∀ (g₀ : G) f,
      sec (Q.sm g₀ f) = (Q.sm g₀ (sec f).1, (sec f).2.map (Comb.mapStep (Q.sm g₀))) := by
  let _ : MulAction G (cell C 2) := Q.act 2
  let _ : MulAction G (cell C 0) := Q.act 0
  let _ : MulAction G (List (cell C 1 × Bool)) := Comb.CombComplex.walkAct (K := M₁ Q)
  obtain ⟨sec, h1, h2⟩ := Comb.exists_equivariant_section (G := G) (Rep Q)
    (fun g₀ f bl h => rep_smul Q g₀ f bl h)
    (fun f => by
      obtain ⟨bl, hbl, hfix⟩ := exists_rep_fixed Q f
      exact ⟨bl, hbl, fun h hh => hfix h hh⟩)
  exact ⟨sec, h1, fun g₀ f => h2 g₀ f⟩

/-- The chosen attaching walks. -/
def sec : cell C 2 → cell C 0 × List (cell C 1 × Bool) := Classical.choose (exists_section Q)

lemma sec_rep (f : cell C 2) : Rep Q f (sec Q f) := (Classical.choose_spec (exists_section Q)).1 f

lemma sec_smul (g₀ : G) (f : cell C 2) :
    sec Q (Q.sm g₀ f) = (Q.sm g₀ (sec Q f).1, (sec Q f).2.map (Comb.mapStep (Q.sm g₀))) :=
  (Classical.choose_spec (exists_section Q)).2 g₀ f

/-- **The combinatorial model of `C`.** -/
def M : Comb.CombComplex G where
  V := cell C 0
  E := cell C 1
  F := cell C 2
  actV := Q.act 0
  actE := Q.act 1
  actF := Q.act 2
  src := (M₁ Q).src
  tgt := (M₁ Q).tgt
  smul_src := (M₁ Q).smul_src
  smul_tgt := (M₁ Q).smul_tgt
  base f := (sec Q f).1
  walk f := (sec Q f).2
  isWalk f := (sec_rep Q f).2.1
  closed f := (sec_rep Q f).2.2.1
  smul_base g₀ f := congrArg Prod.fst (sec_smul Q g₀ f)
  smul_walk g₀ f := congrArg Prod.snd (sec_smul Q g₀ f)

/-! ### The functor to `π₁(M)` -/

/-- The identity of the graph, from `M₁` to `M`. -/
def J : Comb.CombComplex.GMap (M₁ Q) (M Q) where
  fV v := v
  fE e := Comb.CombComplex.edgeHom (M Q) e

lemma J_Fm_step (p : cell C 1 × Bool) :
    (J Q).Fm (Comb.CombComplex.stepHom (M₁ Q) p) = Comb.CombComplex.stepHom (M Q) p := by
  rcases p with ⟨e, b⟩
  cases b
  · exact (J Q).Fm_step_false (e : (M₁ Q).E)
  · exact (J Q).Fm_step_true (e : (M₁ Q).E)

lemma J_Fm_wh (l : List ((M₁ Q).E × Bool)) : ∀ (x : (M₁ Q).V)
    (h : Comb.IsWalk (M₁ Q).src (M₁ Q).tgt x l) (y : (M₁ Q).V)
    (hy : Comb.walkEnd (M₁ Q).src (M₁ Q).tgt x l = y),
    (J Q).Fm ((M₁ Q).wh x l h y hy) = (M Q).wh x l h y hy := by
  induction l with
  | nil =>
    intro x h y hy
    subst hy
    simp only [Comb.CombComplex.wh, Comb.CombComplex.walkHom, eqToHom_refl, Category.comp_id]
    exact (J Q).Fm_id x
  | cons p l ih =>
    intro x h y hy
    have h1 : Comb.stStart (M₁ Q).src (M₁ Q).tgt p = x := h.1
    subst h1
    rw [Comb.CombComplex.wh_cons, Comb.CombComplex.GMap.Fm_comp]
    exact (congrArg₂ (· ≫ ·) (J_Fm_step Q p) (ih _ h.2 y hy)).trans
      (Comb.CombComplex.wh_cons (K := M Q) p l h y hy).symm

variable (v₀ : (M Q).V) (c : ∀ v : (M Q).V, Comb.CombComplex.vtx (M Q) v₀ ⟶ Comb.CombComplex.vtx (M Q) v)

/-- `Ψ₁` followed by the tethered quotient onto `π₁(M, v₀)`. -/
def Ψ₂ : FundamentalGroupoid (Y C) ⥤ SingleObj (Comb.CombComplex.pi1 (M Q) v₀) :=
  Ψ₁ Q ⋙ (J Q).F ⋙ Comb.CombComplex.tq (M Q) v₀ c

lemma hkill' (f : cell C 2) :
    (Ψ₂ Q v₀ c).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))) = 1 := by
  rw [Ψ₂, Functor.comp_map, Functor.comp_map]
  obtain ⟨hx, hl, hend, heq⟩ := sec_rep Q f
  have hw : (J Q).F.map ((M₁ Q).wh (sec Q f).1 (sec Q f).2 hl (sec Q f).1 hend) = (M Q).loop f :=
    J_Fm_wh Q _ _ hl _ hend
  have hJ : (J Q).F.map (eqToHom hx ≫ (M₁ Q).wh (sec Q f).1 (sec Q f).2 hl (sec Q f).1 hend ≫
      eqToHom hx.symm) = eqToHom (congrArg (J Q).F.obj hx) ≫ (M Q).loop f ≫
        eqToHom (congrArg (J Q).F.obj hx).symm := by
    rw [Functor.map_comp, Functor.map_comp, eqToHom_map, eqToHom_map, hw]
    rfl
  rw [heq, hJ]
  exact Comb.CombComplex.tq_loop (K := M Q) (v₀ := v₀) (c := c) f _

/-- **`Ψ₂` kills the attaching loops.** -/
theorem hkill (f : cell C 2) :
    (Ψ₂ Q v₀ c).map ((FundamentalGroupoid.map (g f)).map gen.asHom) = 𝟙 _ :=
  kill_of_path (Ψ₂ Q v₀ c) (hkill' Q v₀ c) f

/-! ### Realizing walks by paths -/

/-- The point of a vertex, in the `1`-skeleton. -/
def vpt (v : cell C 0) : Y C :=
  ⟨(TauCeti.zeroCellPoint C v : X), skeletonLT_mono (C := C) (by norm_num)
    (TauCeti.zeroCellPoint C v).2⟩

omit [MulAction G ↑C] in
lemma vpt_vOf (p : P0 C) : (vpt (vOf p) : X) = p := by
  show ((TauCeti.zeroCellPoint C (vOf p)) : X) = p
  rw [← TauCeti.zeroCellEquiv_apply, vOf, Equiv.apply_symm_apply]

lemma vpt_src (e : cell C 1) : vpt ((M₁ Q).src e) = pY e (-1) := by
  apply Subtype.ext
  have h := pY_pt e false
  simp only [Bool.false_eq_true, if_false] at h
  exact (vpt_vOf _).trans h.symm

lemma vpt_tgt (e : cell C 1) : vpt ((M₁ Q).tgt e) = pY e 1 := by
  apply Subtype.ext
  have h := pY_pt e true
  simp only [if_true] at h
  exact (vpt_vOf _).trans h.symm

/-- The path along a signed edge. -/
def stepPath : ∀ p : cell C 1 × Bool,
    Path (vpt (Comb.stStart (M₁ Q).src (M₁ Q).tgt p)) (vpt (Comb.stEnd (M₁ Q).src (M₁ Q).tgt p))
  | (e, true) => (edgePath e).cast (vpt_src Q e) (vpt_tgt Q e)
  | (e, false) => (edgePath e).symm.cast (vpt_tgt Q e) (vpt_src Q e)

/-- The path along a walk. -/
def wpath : ∀ (x : cell C 0) (l : List (cell C 1 × Bool)), Comb.IsWalk (M₁ Q).src (M₁ Q).tgt x l →
    Path (vpt x) (vpt (Comb.walkEnd (M₁ Q).src (M₁ Q).tgt x l))
  | x, [], _ => Path.refl _
  | _, p :: l, h => ((stepPath Q p).cast (congrArg vpt h.1.symm) rfl).trans (wpath _ l h.2)

lemma Ψ₁_obj_vpt (v : cell C 0) :
    (Ψ₁ Q).obj (FundamentalGroupoid.mk (vpt v)) = Comb.CombComplex.vtx (M₁ Q) v := by
  refine (Ψ_obj (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e) (vpt v)).trans ?_
  rw [obj_of_mem_P0 (vt Q) (TauCeti.zeroCellPoint C v).2]
  show Comb.CombComplex.vtx (M₁ Q) ((TauCeti.zeroCellEquiv C).symm ⟨_, _⟩) = _
  congr 1
  exact (TauCeti.zeroCellEquiv C).symm_apply_apply v

lemma Ψ₁_edgePath (e : cell C 1) :
    Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (edgePath e))))
      (Comb.CombComplex.edgeHom (M₁ Q) e) := by
  obtain ⟨h1, h2, h⟩ := Ψ_map_edgePath (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e) e
  exact ⟨h1, h2.symm, h⟩

lemma Ψ₁_stepPath (p : cell C 1 × Bool) :
    Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (stepPath Q p))))
      (Comb.CombComplex.stepHom (M₁ Q) p) := by
  rcases p with ⟨e, b⟩
  cases b
  · show Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk ((edgePath e).symm.cast (vpt_tgt Q e) (vpt_src Q e))))) _
    rw [Path.Homotopic.Quotient.mk_cast, map_fromPath_cast]
    refine ((Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)).trans ?_
    have hinv := Conj.inv (Ψ₁_edgePath Q e)
    rw [← Functor.map_inv] at hinv
    have e1 : FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (edgePath e).symm) =
        inv (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (edgePath e))) := by
      rw [← Groupoid.inv_eq_inv]; rfl
    have e2 : Comb.CombComplex.stepHom (M₁ Q) (e, false) =
        inv (Comb.CombComplex.edgeHom (M₁ Q) e) := Groupoid.inv_eq_inv _
    rw [e1]
    refine hinv.trans ⟨rfl, rfl, ?_⟩
    erw [Category.id_comp, Category.comp_id]
    exact e2.symm
  · show Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk ((edgePath e).cast (vpt_src Q e) (vpt_tgt Q e))))) _
    rw [Path.Homotopic.Quotient.mk_cast, map_fromPath_cast]
    exact ((Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)).trans (Ψ₁_edgePath Q e)

lemma Ψ₁_wpath : ∀ (x : cell C 0) (l : List (cell C 1 × Bool))
    (h : Comb.IsWalk (M₁ Q).src (M₁ Q).tgt x l),
    Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (wpath Q x l h))))
      ((M₁ Q).walkHom x l h)
  | x, [], h => by
    show Conj ((Ψ₁ Q).map (𝟙 _)) (𝟙 _)
    rw [CategoryTheory.Functor.map_id]
    exact ⟨Ψ₁_obj_vpt Q x, (Ψ₁_obj_vpt Q x).symm, by simp⟩
  | x, p :: l, h => by
    have hstep : Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
        ((stepPath Q p).cast (congrArg vpt h.1.symm) rfl)))) (Comb.CombComplex.stepHom (M₁ Q) p) := by
      rw [Path.Homotopic.Quotient.mk_cast, map_fromPath_cast]
      exact ((Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)).trans (Ψ₁_stepPath Q p)
    have hc := Conj.comp hstep (Ψ₁_wpath _ l h.2)
    show Conj ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      (((stepPath Q p).cast (congrArg vpt h.1.symm) rfl).trans (wpath Q _ l h.2))))) _
    rw [fromPath_mk_trans, Functor.map_comp]
    exact hc.trans (Conj.eqToHom_left _ _).symm

variable {v₀ c} in
/-- **A closed walk at `v₀`, realized by a path, goes to its class in `π₁(M, v₀)`.** -/
lemma Ψ₂_wpath (hc : c v₀ = 𝟙 _) (l : List (cell C 1 × Bool))
    (h : Comb.IsWalk (M₁ Q).src (M₁ Q).tgt v₀ l)
    (he : Comb.walkEnd (M₁ Q).src (M₁ Q).tgt v₀ l = v₀) :
    toG ((Ψ₂ Q v₀ c).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      (wpath Q v₀ l h)))) =
      (QuotientGroup.mk ((M Q).wh v₀ l h v₀ he : Comb.CombComplex.graphPi1 (M Q) v₀) :
        Comb.CombComplex.pi1 (M Q) v₀) := by
  have h1 := Conj.map (J Q).F (Ψ₁_wpath Q v₀ l h)
  have h2 : Conj ((J Q).F.map ((M₁ Q).walkHom v₀ l h)) ((M Q).wh v₀ l h v₀ he) := by
    have : (M₁ Q).walkHom v₀ l h = (M₁ Q).wh v₀ l h v₀ he ≫ eqToHom (by rw [he]) := by
      simp [Comb.CombComplex.wh]
    rw [this, Functor.map_comp, eqToHom_map]
    exact (Conj.eqToHom_right _ _).trans (by rw [show (J Q).F.map ((M₁ Q).wh v₀ l h v₀ he) =
      (M Q).wh v₀ l h v₀ he from J_Fm_wh Q l v₀ h v₀ he]; exact Conj.refl _)
  have h3 := Conj.eq_singleObj (Conj.map (Comb.CombComplex.tq (M Q) v₀ c) (h1.trans h2))
  refine h3.trans ?_
  show (QuotientGroup.mk _ : Comb.CombComplex.pi1 (M Q) v₀) = _
  congr 1
  show (c v₀ ≫ (M Q).wh v₀ l h v₀ he ≫ Groupoid.inv (c v₀) : _) = (M Q).wh v₀ l h v₀ he
  rw [hc]
  simp [Groupoid.inv_eq_inv]

/-! ### Connectivity -/

/-- The vertex points are joined in the `1`-skeleton, if `C` is path connected. -/
lemma joined_vpt (hC : ∀ a b : C, Joined a b) (v w : cell C 0) : Joined (vpt v) (vpt w) := by
  have hYC : (Y C : Set X) ⊆ C := (skeletonLT C _).subset_complex
  refine (TauCeti.joined_skeletonLT_iff (C := C) (n := 1) one_pos rfl hYC).mp ?_
  exact hC _ _

lemma nonempty_hom (hC : ∀ a b : C, Joined a b) (v w : (M Q).V) :
    Nonempty (Comb.CombComplex.vtx (M Q) v ⟶ Comb.CombComplex.vtx (M Q) w) := by
  obtain ⟨γ⟩ := joined_vpt hC v w
  have m := (J Q).F.map ((Ψ₁ Q).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))
  exact ⟨eqToHom (congrArg (J Q).F.obj (Ψ₁_obj_vpt Q v)).symm ≫ m ≫
    eqToHom (congrArg (J Q).F.obj (Ψ₁_obj_vpt Q w))⟩

open Classical in
/-- Connectors from `v₀`, with `conn v₀ = 𝟙`. -/
def conn (hC : ∀ a b : C, Joined a b) (v : (M Q).V) :
    Comb.CombComplex.vtx (M Q) v₀ ⟶ Comb.CombComplex.vtx (M Q) v :=
  if h : v = v₀ then eqToHom (by rw [h]) else Classical.choice (nonempty_hom Q hC v₀ v)

lemma conn_self (hC : ∀ a b : C, Joined a b) : conn Q v₀ hC v₀ = 𝟙 _ := by
  simp [conn]

/-! ### The map on fundamental groups -/

/-- **The functor out of `Π(X²)`.** -/
def Θ₀ (hC : ∀ a b : C, Joined a b) :
    FundamentalGroupoid (Z C) ⥤ SingleObj (Comb.CombComplex.pi1 (M Q) v₀) :=
  TwoCells.Θ (Ψ₂ Q v₀ (conn Q v₀ hC)) (hkill Q v₀ (conn Q v₀ hC))

/-- The base point in the `2`-skeleton. -/
def z₀ : Z C := TwoCells.ι (vpt v₀)

/-- **The homomorphism `π₁(X², v₀) → π₁(M, v₀)`.** -/
def φZ (hC : ∀ a b : C, Joined a b) :
    FundamentalGroup (Z C) (z₀ Q v₀) →* Comb.CombComplex.pi1 (M Q) v₀ where
  toFun γ := toG ((Θ₀ Q v₀ hC).map γ.asHom)
  map_one' := by
    show toG ((Θ₀ Q v₀ hC).map (𝟙 _)) = 1
    rw [CategoryTheory.Functor.map_id]
    rfl
  map_mul' γ δ := by
    show toG ((Θ₀ Q v₀ hC).map (δ.asHom ≫ γ.asHom)) = _
    rw [Functor.map_comp]
    rfl

theorem φZ_surjective (hC : ∀ a b : C, Joined a b) : Function.Surjective (φZ Q v₀ hC) := by
  intro q
  induction q using QuotientGroup.induction_on with
  | H w =>
  obtain ⟨x, y, hx, hy, l, hl, he, -, hw⟩ :=
    Comb.CombComplex.walkRep_univ (K := M Q) (w : Comb.CombComplex.vtx (M Q) v₀ ⟶ _)
  have hx' : x = v₀ := (Comb.CombComplex.vtx_injective hx).symm
  have hy' : y = v₀ := Comb.CombComplex.vtx_injective hy
  subst x y
  have hw' : w = (M Q).wh v₀ l hl v₀ he := by simp at hw; exact hw
  let γ : Path (vpt v₀) (vpt v₀) := (wpath Q v₀ l hl).cast rfl (congrArg vpt he.symm)
  refine ⟨FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (γ.map TwoCells.ι.continuous)), ?_⟩
  have h1 := Functor.congr_hom (TwoCells.Θ_restrict (Ψ₂ Q v₀ (conn Q v₀ hC)) (hkill Q v₀ (conn Q v₀ hC)))
    (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))
  have h2 : Conj ((FundamentalGroupoid.map TwoCells.ι ⋙ Θ₀ Q v₀ hC).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))
      ((Ψ₂ Q v₀ (conn Q v₀ hC)).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) :=
    ⟨_, _, h1⟩
  have h3 : Conj ((Ψ₂ Q v₀ (conn Q v₀ hC)).map (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk γ)))
      ((Ψ₂ Q v₀ (conn Q v₀ hC)).map (FundamentalGroupoid.fromPath
        (Path.Homotopic.Quotient.mk (wpath Q v₀ l hl)))) := by
    show Conj ((Ψ₂ Q v₀ (conn Q v₀ hC)).map (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk ((wpath Q v₀ l hl).cast rfl (congrArg vpt he.symm))))) _
    rw [Path.Homotopic.Quotient.mk_cast, map_fromPath_cast]
    exact (Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)
  have h4 := Conj.eq_singleObj (h2.trans h3)
  rw [Ψ₂_wpath Q (conn_self Q v₀ hC) l hl he] at h4
  rw [hw']
  exact h4

end Model

end CDCompact.Bridge

end
