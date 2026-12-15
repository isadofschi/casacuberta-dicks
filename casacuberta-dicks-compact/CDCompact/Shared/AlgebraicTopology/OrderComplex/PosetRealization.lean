/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.ExternalTopology
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected
import TauCeti.AlgebraicTopology.SimplicialSet.Realization.PiZero
import TauCeti.AlgebraicTopology.SimplicialSet.TopAdj
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Naturality
import TauCeti.AlgebraicTopology.Singular.Reduced
import TauCeti.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex

/-!
# Connectivity and `H₁` of the realization of a poset

For a poset `P`, with `|N(P)| = posetRealization P`:
* `reflTransGen_of_connectedSpace`: if `|N(P)|` is connected, `P` is nonempty and any two
  elements are joined by a zigzag of comparable pairs (a continuous map to the discrete set of
  zigzag classes is constant);
* `connectedSpace_of_reflTransGen`: conversely (via `SSet.π₀EquivZerothHomotopy`);
* `cobHyp_of_hOneZero`: if `P` is zigzag connected and `H₁(|N(P)|; ℤ) = 0`, every integral
  `1`-cocycle `c` on comparability pairs is a real coboundary (`Nerve.CobHyp`).

For the last one, `c` defines a map `Φ : |N(P)| → ℝ/ℤ`, `sx, w ↦ ∑ᵢ wᵢ c(sx₀, sxᵢ)`, sending
every vertex to `0`. Edge paths lift to `ℝ` with displacement `c x y`. Two edge-walks from a
base point to `x` with lifted displacements `r, r'` give a loop whose image under `Φ` has
winding number `r - r'`; since its class lies in the image of `H₁(|N(P)|) = 0`, the Hurewicz
isomorphism for the circle forces `r = r'`. So `h x := r` is well defined, and `c = δh`.
-/

open CategoryTheory Simplicial Convexity unitInterval Relation
open CDCompact.Nerve (CobHyp)

namespace CDCompact.PosetRealization

/-! ### Maps out of geometric realizations -/

section Realize

variable {X : SSet.{0}} {T : TopCat.{0}}

/-- A map out of `|X|` from a natural family of maps on simplices. -/
noncomputable def realizeHom
    (f : ∀ n : SimplexCategoryᵒᵖ, X.obj n → C(StdSimplex ℝ (Fin (n.unop.len + 1)), T))
    (hf : ∀ (n m : SimplexCategoryᵒᵖ) (θ : n ⟶ m) (x : X.obj n),
      f m (X.map θ x) = (f n x).comp ⟨StdSimplex.map θ.unop, by fun_prop⟩) : |X| ⟶ T :=
  (sSetTopAdj.homEquiv X T).symm
    { app := fun n => ↾fun x => (T.toSSetObjEquiv n).symm (f n x)
      naturality := by
        intro n m θ
        ext x
        change (T.toSSetObjEquiv m).symm (f m (X.map θ x)) =
          (TopCat.toSSet.obj T).map θ.unop.op ((T.toSSetObjEquiv n).symm (f n x))
        rw [TopCat.toSSetObjEquiv_symm_naturality, hf] }

lemma realizeHom_apply
    (f : ∀ n : SimplexCategoryᵒᵖ, X.obj n → C(StdSimplex ℝ (Fin (n.unop.len + 1)), T))
    (hf : ∀ (n m : SimplexCategoryᵒᵖ) (θ : n ⟶ m) (x : X.obj n),
      f m (X.map θ x) = (f n x).comp ⟨StdSimplex.map θ.unop, by fun_prop⟩)
    {n : ℕ} (x : X _⦋n⦌) (w : StdSimplex ℝ (Fin (n + 1))) :
    realizeHom f hf (SSet.toTopObjMk x w) = f _ x w := by
  rw [SSet.apply_toTopObjMk, realizeHom, Equiv.apply_symm_apply]
  change T.toSSetObjEquiv _ ((T.toSSetObjEquiv _).symm (f _ x)) w = _
  rw [Equiv.apply_symm_apply]

end Realize

/-! ### Vertices and edges of `|N(P)|` -/

section Nerve

variable {P : Type} [PartialOrder P]

lemma obj_le {n : ℕ} (sx : ComposableArrows P n) {i j : Fin (n + 1)} (h : i ≤ j) :
    sx.obj i ≤ sx.obj j :=
  leOfHom (sx.map (homOfLE h))

/-- The point of a vertex. -/
noncomputable def pt (x : P) : posetRealization P :=
  SSet.toTopObjMk (X := nerve P) (n := 0) (ComposableArrows.mk₀ x) (StdSimplex.single 0)

lemma toTopObjMk_single {n : ℕ} (sx : (nerve P) _⦋n⦌) (i : Fin (n + 1)) :
    SSet.toTopObjMk sx (StdSimplex.single i) = pt (sx.obj i) := by
  have h := SSet.toTopObjMk_map (SimplexCategory.const ⦋0⦌ ⦋n⦌ i) sx (StdSimplex.single 0)
  rw [StdSimplex.map_single] at h
  rw [pt, show (SimplexCategory.const ⦋0⦌ ⦋n⦌ i) 0 = i from rfl] at *
  rw [← h]
  congr 1

/-- The `1`-simplex of `x ≤ y`. -/
def edge {x y : P} (h : x ≤ y) : (nerve P) _⦋1⦌ := ComposableArrows.mk₁ (homOfLE h)

/-- The edge path from `x` to `y`. -/
noncomputable def ep {x y : P} (h : x ≤ y) : Path (pt x) (pt y) :=
  (TauCeti.TopCat.path₁ ((sSetTopAdj.unit.app (nerve P)).app _ (edge h))).cast
    (toTopObjMk_single (edge h) 0).symm (toTopObjMk_single (edge h) 1).symm

lemma ep_apply {x y : P} (h : x ≤ y) (t : I) :
    ep h t = SSet.toTopObjMk (edge h) (StdSimplex.homeomorphI.symm t) := by
  exact TauCeti.TopCat.path₁_apply _ t

/-! ### Connectivity -/

/-- Zigzag classes. -/
abbrev Zig (P : Type) [PartialOrder P] := Quot (fun a b : P => a ≤ b)

instance : TopologicalSpace (Zig P) := ⊥
instance : DiscreteTopology (Zig P) := ⟨rfl⟩

/-- The map from `|N(P)|` to the discrete set of zigzag classes. -/
noncomputable def toZig : posetRealization P ⟶ TopCat.of (Zig P) :=
  realizeHom (X := nerve P) (fun n sx => ContinuousMap.const _ (Quot.mk _ (sx.obj 0)))
    (by
      intro n m θ sx
      ext w
      change Quot.mk _ (sx.obj (θ.unop 0)) = Quot.mk _ (sx.obj 0)
      exact (Quot.sound (obj_le sx (Fin.zero_le _))).symm)

lemma reflTransGen_of_eqvGen {a b : P} (h : EqvGen (fun a b : P => a ≤ b) a b) :
    ReflTransGen (SymmGen (· ≤ ·)) a b := by
  induction h with
  | rel x y hxy => exact ReflTransGen.single (Or.inl hxy)
  | refl => exact ReflTransGen.refl
  | symm _ _ _ ih => exact _root_.symm ih
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

theorem reflTransGen_of_connectedSpace (h : ConnectedSpace (posetRealization P)) :
    Nonempty P ∧ ∀ x y : P, ReflTransGen (SymmGen (· ≤ ·)) x y := by
  have hval : ∀ x : P, toZig (pt x) = Quot.mk _ x := by
    intro x
    exact realizeHom_apply (X := nerve P) _ _ (ComposableArrows.mk₀ x) (StdSimplex.single 0)
  refine ⟨?_, fun x y => ?_⟩
  · obtain ⟨p⟩ := h.toNonempty
    obtain ⟨x, -⟩ := Quot.exists_rep (toZig p)
    exact ⟨x⟩
  · have hc := PreconnectedSpace.constant inferInstance (toZig (P := P)).hom.continuous
      (x := pt x) (y := pt y)
    change toZig (pt x) = toZig (pt y) at hc
    rw [hval, hval] at hc
    exact reflTransGen_of_eqvGen (Quot.eqvGen_exact hc)

theorem connectedSpace_of_reflTransGen (hne : Nonempty P) (hconn : ∀ x y : P, ReflTransGen (SymmGen (· ≤ ·)) x y) :
    ConnectedSpace (posetRealization P) := by
  have hv : ∀ v : (nerve P) _⦋0⦌, v = ComposableArrows.mk₀ (v.obj 0) :=
    fun v => ComposableArrows.ext₀ rfl
  have hstep : ∀ a b : P, a ≤ b → SSet.π₀.mk (X := nerve P) (ComposableArrows.mk₀ a) =
      SSet.π₀.mk (ComposableArrows.mk₀ b) :=
    fun a b h => SSet.π₀.sound (nerve.edgeMk (homOfLE h))
  have hall : ∀ a b : P, SSet.π₀.mk (X := nerve P) (ComposableArrows.mk₀ a) =
      SSet.π₀.mk (ComposableArrows.mk₀ b) := by
    intro a b
    induction hconn a b with
    | refl => rfl
    | tail _ hbc ih =>
      rcases hbc with h | h
      · exact ih.trans (hstep _ _ h)
      · exact ih.trans (hstep _ _ h).symm
  haveI : Subsingleton (SSet.π₀ (nerve P)) := ⟨fun c d => by
    induction c using SSet.π₀.rec with | mk u => ?_
    induction d using SSet.π₀.rec with | mk v => ?_
    rw [hv u, hv v]
    exact hall _ _⟩
  have hpc : PathConnectedSpace (posetRealization P) := by
    rw [pathConnectedSpace_iff_zerothHomotopy]
    exact ⟨⟨(SSet.π₀EquivZerothHomotopy (nerve P)) (SSet.π₀.mk
      (ComposableArrows.mk₀ hne.some))⟩, (SSet.π₀EquivZerothHomotopy (nerve P)).symm.subsingleton⟩
  infer_instance

/-! ### Cocycles and the circle -/

section Cocycle

variable (c : P → P → ℤ) (hc : ∀ x y z, x ≤ y → y ≤ z → c x z = c x y + c y z)

include hc in
lemma c_self (x : P) : c x x = 0 := by
  have := hc x x x le_rfl le_rfl
  omega

/-- The real lift on a simplex. -/
noncomputable def L {n : ℕ} (sx : ComposableArrows P n) (w : StdSimplex ℝ (Fin (n + 1))) : ℝ :=
  ∑ i, w.weights i * (c (sx.obj 0) (sx.obj i) : ℝ)

lemma sum_map {m n : ℕ} (f : Fin (m + 1) → Fin (n + 1)) (w : StdSimplex ℝ (Fin (m + 1)))
    (g : Fin (n + 1) → ℝ) :
    ∑ i, (StdSimplex.map f w).weights i * g i = ∑ j, w.weights j * g (f j) := by
  rw [StdSimplex.weights_map]
  calc ∑ i, (w.weights.mapDomain f) i * g i
      = (w.weights.mapDomain f).sum (fun i r => r * g i) :=
        (Finsupp.sum_fintype (w.weights.mapDomain f) (fun i r => r * g i) (fun _ => zero_mul _)).symm
    _ = w.weights.sum (fun j r => r * g (f j)) :=
        Finsupp.sum_mapDomain_index (fun _ => zero_mul _) (fun _ _ _ => add_mul _ _ _)
    _ = ∑ j, w.weights j * g (f j) :=
        Finsupp.sum_fintype w.weights (fun j r => r * g (f j)) (fun _ => zero_mul _)

lemma coe_int_eq_zero (k : ℤ) : ((k : ℝ) : AddCircle (1 : ℝ)) = 0 :=
  (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩

include hc in
/-- The map `|N(P)| → ℝ/ℤ` of the cocycle `c`. -/
noncomputable def phi : posetRealization P ⟶ TopCat.of (AddCircle (1 : ℝ)) :=
  realizeHom (X := nerve P)
    (fun n sx => ⟨fun w => ((L c sx w : ℝ) : AddCircle (1 : ℝ)),
      (AddCircle.continuous_mk' (1 : ℝ)).comp (by unfold L; fun_prop)⟩)
    (by
      intro n m θ sx
      ext w
      change ((L c ((nerve P).map θ sx) w : ℝ) : AddCircle (1 : ℝ)) =
        ((L c sx (StdSimplex.map θ.unop w) : ℝ) : AddCircle (1 : ℝ))
      have key : L c sx (StdSimplex.map θ.unop w) =
          (c (sx.obj 0) (sx.obj (θ.unop 0)) : ℝ) + L c ((nerve P).map θ sx) w := by
        simp only [L]
        rw [sum_map]
        have hsplit : ∀ j, w.weights j * (c (sx.obj 0) (sx.obj (θ.unop j)) : ℝ) =
            w.weights j * (c (sx.obj 0) (sx.obj (θ.unop 0)) : ℝ) +
              w.weights j * (c (sx.obj (θ.unop 0)) (sx.obj (θ.unop j)) : ℝ) := by
          intro j
          have e := hc _ _ _ (obj_le sx (Fin.zero_le (θ.unop 0)))
            (obj_le sx (θ.unop.toOrderHom.monotone (Fin.zero_le j)))
          have e' : (c (sx.obj 0) (sx.obj (θ.unop j)) : ℝ) =
              c (sx.obj 0) (sx.obj (θ.unop 0)) + c (sx.obj (θ.unop 0)) (sx.obj (θ.unop j)) := by
            exact_mod_cast e
          linear_combination (w.weights j) * e'
        rw [Finset.sum_congr rfl (fun j _ => hsplit j), Finset.sum_add_distrib,
          ← Finset.sum_mul, StdSimplex.total_of_fintype, one_mul]
        rfl
      rw [key, AddCircle.coe_add, coe_int_eq_zero, zero_add])

lemma phi_apply {n : ℕ} (sx : (nerve P) _⦋n⦌) (w : StdSimplex ℝ (Fin (n + 1))) :
    phi c hc (SSet.toTopObjMk sx w) = ((L c sx w : ℝ) : AddCircle (1 : ℝ)) := by
  rw [phi, realizeHom_apply]
  rfl

lemma phi_pt (x : P) : phi c hc (pt x) = 0 := by
  refine (phi_apply c hc (n := 0) (ComposableArrows.mk₀ x) _).trans ?_
  simp [L, c_self c hc]

lemma phi_ep {x y : P} (h : x ≤ y) (t : I) :
    phi c hc (ep h t) = (((t : ℝ) * c x y : ℝ) : AddCircle (1 : ℝ)) := by
  rw [ep_apply]
  refine (phi_apply c hc (edge h) _).trans ?_
  have hw : (StdSimplex.homeomorphI.symm t).weights 1 = t := by
    rw [← StdSimplex.homeomorphI_apply_coe, Homeomorph.apply_symm_apply]
  change (((∑ i : Fin 2, (StdSimplex.homeomorphI.symm t).weights i *
    (c x ((edge h).obj i) : ℝ)) : ℝ) : AddCircle (1 : ℝ)) = _
  rw [Fin.sum_univ_two]
  change (((StdSimplex.homeomorphI.symm t).weights 0 * (c x x : ℝ) +
    (StdSimplex.homeomorphI.symm t).weights 1 * (c x y : ℝ) : ℝ) : AddCircle (1 : ℝ)) = _
  rw [c_self c hc, hw]
  simp

/-- Displacements of lifted paths from the base point `b` to `x`. -/
def S (b x : P) : Set ℝ :=
  {r | ∃ (p : Path (pt b) (pt x)) (f : Path (0 : ℝ) r),
    ∀ t, ((f t : ℝ) : AddCircle (1 : ℝ)) = phi c hc (p t)}

lemma S_coe {b x : P} {r : ℝ} (hr : r ∈ S c hc b x) : ((r : ℝ) : AddCircle (1 : ℝ)) = 0 := by
  obtain ⟨p, f, hf⟩ := hr
  have := hf 1
  rwa [Path.target, Path.target, phi_pt] at this

lemma S_base (b : P) : (0 : ℝ) ∈ S c hc b b :=
  ⟨Path.refl _, Path.refl _, fun t => by simpa using (phi_pt c hc b).symm⟩

lemma S_fwd {b x y : P} (h : x ≤ y) {r : ℝ} (hr : r ∈ S c hc b x) :
    r + c x y ∈ S c hc b y := by
  have h0 := S_coe c hc hr
  obtain ⟨p, f, hf⟩ := hr
  let g : Path r (r + c x y) :=
    { toFun := fun t => r + (t : ℝ) * c x y
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }
  have key : ∀ s : I, ((g s : ℝ) : AddCircle (1 : ℝ)) = phi c hc (ep h s) := by
    intro s
    rw [phi_ep]
    change ((r + (s : ℝ) * (c x y : ℝ) : ℝ) : AddCircle (1 : ℝ)) = _
    rw [AddCircle.coe_add, h0, zero_add]
  refine ⟨p.trans (ep h), f.trans g, fun t => ?_⟩
  rw [Path.trans_apply, Path.trans_apply]
  split_ifs
  · exact hf _
  · exact key _

lemma S_bwd {b x y : P} (h : x ≤ y) {r : ℝ} (hr : r ∈ S c hc b y) :
    r - c x y ∈ S c hc b x := by
  have h0 := S_coe c hc hr
  obtain ⟨p, f, hf⟩ := hr
  let g : Path r (r - c x y) :=
    { toFun := fun t => r - (t : ℝ) * c x y
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }
  have key : ∀ s : I, ((g s : ℝ) : AddCircle (1 : ℝ)) = phi c hc ((ep h).symm s) := by
    intro s
    rw [Path.symm_apply, Function.comp_apply, phi_ep, coe_symm_eq]
    change ((r - (s : ℝ) * (c x y : ℝ) : ℝ) : AddCircle (1 : ℝ)) = _
    rw [show (1 - (s : ℝ)) * (c x y : ℝ) = (c x y : ℝ) + -((s : ℝ) * c x y) by ring,
      show r - (s : ℝ) * (c x y : ℝ) = r + -((s : ℝ) * c x y) by ring,
      AddCircle.coe_add, AddCircle.coe_add, h0, coe_int_eq_zero]
  refine ⟨p.trans (ep h).symm, f.trans g, fun t => ?_⟩
  rw [Path.trans_apply, Path.trans_apply]
  split_ifs
  · exact hf _
  · exact key _

/-- The integral `H₁` of `|N(P)|` vanishing forces winding numbers of `Φ`-images of loops to
vanish. -/
lemma winding_zero (hH : HOneZero (posetRealization P)) {b : P} (γ : Path (pt b) (pt b))
    (F : C(I, ℝ)) (hF : ∀ t, ((F t : ℝ) : AddCircle (1 : ℝ)) = phi c hc (γ t)) :
    F 1 = F 0 := by
  let Y := posetRealization P
  let g : C(Y, AddCircle (1 : ℝ)) := (phi c hc).hom
  let γ' := γ.map g.continuous
  have hzero : TauCeti.HurewiczOne.H₁AddEquivHomology ℤ (TopCat.of Y)
      (TauCeti.HurewiczOne.loopClass ℤ γ) = 0 := @Subsingleton.elim _ hH _ _
  have h1 := ContinuousMap.singularHomologyMap_loopClass (R := ℤ) g γ
  rw [hzero, map_zero] at h1
  have h2 : TauCeti.HurewiczOne.loopClass ℤ (X := TopCat.of (AddCircle (1 : ℝ))) γ' = 0 :=
    (AddEquiv.map_eq_zero_iff _).1 h1.symm
  have h3 := TauCeti.HurewiczOne.hurewiczAddEquiv_symm_loopClass (e := RingEquiv.refl ℤ)
    (X := TopCat.of (AddCircle (1 : ℝ))) _ γ'
  rw [h2, map_zero] at h3
  have h4 : (Group.Abelianization.of : FundamentalGroup (AddCircle (1 : ℝ)) _ →* _)
      (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk γ')) = 1 := by
    have := congrArg Additive.toMul h3.symm
    simpa using this
  haveI : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩
  have h5 := congrArg (Group.Abelianization.lift (AddCircle.windingNumberIso _).toMonoidHom) h4
  rw [Group.Abelianization.lift_apply_of, map_one] at h5
  have hw := AddCircle.windingNumber_eq_div γ' F (funext fun t => hF t)
  have h6 : AddCircle.windingNumber (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk γ')) = 0 := by
    rw [AddCircle.windingNumber]
    change Multiplicative.toAdd (AddCircle.windingNumberIso _ _) = 0
    rw [show AddCircle.windingNumberIso _ _ = 1 from h5]
    rfl
  rw [show (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk γ')) = _ from rfl] at h6
  rw [h6] at hw
  simp at hw
  linarith

lemma S_unique (hH : HOneZero (posetRealization P)) {b x : P} {r r' : ℝ}
    (hr : r ∈ S c hc b x) (hr' : r' ∈ S c hc b x) : r = r' := by
  have h0 := S_coe c hc hr
  have h0' := S_coe c hc hr'
  obtain ⟨p, f, hf⟩ := hr
  obtain ⟨p', f', hf'⟩ := hr'
  let g' : Path (r - r') r :=
    { toFun := fun t => f' t + (r - r')
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }
  have key : ∀ s : I, ((g'.symm s : ℝ) : AddCircle (1 : ℝ)) = phi c hc (p'.symm s) := by
    intro s
    simp only [Path.symm_apply, Function.comp_apply]
    change ((f' _ + (r - r') : ℝ) : AddCircle (1 : ℝ)) = _
    rw [AddCircle.coe_add, hf', AddCircle.coe_sub, h0, h0', sub_zero, add_zero]
  have := winding_zero c hc hH (p.trans p'.symm) (f.trans g'.symm).toContinuousMap (fun t => by
    change (((f.trans g'.symm) t : ℝ) : AddCircle (1 : ℝ)) = _
    rw [Path.trans_apply, Path.trans_apply]
    split_ifs
    · exact hf _
    · exact key _)
  change (f.trans g'.symm) 1 = (f.trans g'.symm) 0 at this
  rw [Path.target, Path.source] at this
  linarith

end Cocycle

theorem cobHyp_of_hOneZero (hconn : ∀ x y : P, ReflTransGen (SymmGen (· ≤ ·)) x y)
    (hH : HOneZero (posetRealization P)) : CobHyp P := by
  intro c hc
  by_cases hne : Nonempty P
  swap
  · exact ⟨fun _ => 0, fun x => (hne ⟨x⟩).elim⟩
  obtain ⟨b⟩ := hne
  have hS : ∀ x, (S c hc b x).Nonempty := by
    intro x
    induction hconn b x with
    | refl => exact ⟨0, S_base c hc b⟩
    | tail _ hyz ih =>
      obtain ⟨r, hr⟩ := ih
      rcases hyz with h | h
      · exact ⟨_, S_fwd c hc h hr⟩
      · exact ⟨_, S_bwd c hc h hr⟩
  refine ⟨fun x => (hS x).some, fun x y hxy => ?_⟩
  have := S_unique c hc hH (S_fwd c hc hxy (hS x).some_mem) (hS y).some_mem
  linarith

end Nerve

end CDCompact.PosetRealization
