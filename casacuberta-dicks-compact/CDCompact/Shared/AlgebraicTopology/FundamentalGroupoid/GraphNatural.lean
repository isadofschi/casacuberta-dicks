/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.GraphFunctor

/-!
# Naturality of the graph functor under cellular self-maps

Let `h : X¹ → X¹` be continuous and send vertices to vertices (`τ`) and each characteristic map
of a `1`-cell to another (`h ∘ map e = map (σ e)` on the closed interval). Then
`Π(h) ⋙ Ψ vt ed = Ψ (vt ∘ τ) ed'`, where `ed' e` is `ed (σ e)` up to the identifications
`τ (e(±1)) = (σ e)(±1)` (`Graph.Ψ_natural`). Applied to the action of a group by cellular maps,
this is the equivariance of `Ψ`.

The proof is the uniqueness of the glued functor (`TauCeti.FundamentalGroupoid.eq_glueTwo`): `h`
preserves the vertex neighbourhood `U` and the open edges `W`, and on each piece both sides are
codiscrete functors with matching labels.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory

namespace CDCompact.Bridge.Graph

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- The point `map 1 e y` of the `1`-skeleton. -/
def eY (e : cell C 1) {y : Fin 1 → ℝ} (hy : ‖y‖ ≤ 1) : Y C :=
  ⟨map 1 e y, TauCeti.map_mem_skeletonLT_succ e hy⟩

section Natural

variable {C' : Set X} [CWComplex C'] (h : C(Y C', Y C)) (σ : cell C' 1 → cell C 1)
  (τ : P0 C' → P0 C)
  (h0 : ∀ (x : Y C') (hx : (x : X) ∈ P0 C'), ((h x : Y C) : X) = (τ ⟨x, hx⟩ : X))
  (h1 : ∀ (e : cell C' 1) {y : Fin 1 → ℝ} (hy : ‖y‖ ≤ 1), ((h (eY e hy) : Y C) : X) = map 1 (σ e) y)

include h1 in
lemma h_of_mem_W {x : Y C'} (hx : x ∈ W C') :
    ((h x : Y C) : X) = map 1 (σ (edgeOf hx)) (TauCeti.openCellChart 1 (edgeOf hx) x) := by
  have hxe : x = eY (edgeOf hx) (norm_chart_lt hx).le := Subtype.ext (map_coord hx).symm
  conv_lhs => rw [hxe]
  exact h1 _ _

include h1 in
lemma h_mem_openCell {x : Y C'} (hx : x ∈ W C') : ((h x : Y C) : X) ∈ openCell 1 (σ (edgeOf hx)) := by
  rw [h_of_mem_W h σ h1 hx]
  exact ⟨_, mem_ball_zero_iff.mpr (norm_chart_lt hx), rfl⟩

include h1 in
lemma h_mem_W {x : Y C'} (hx : x ∈ W C') : h x ∈ W C :=
  mem_W_of_mem_openCell (h_mem_openCell h σ h1 hx)

include h1 in
lemma edgeOf_h {x : Y C'} (hx : x ∈ W C') (hx' : h x ∈ W C) : edgeOf hx' = σ (edgeOf hx) :=
  edgeOf_eq hx' (h_mem_openCell h σ h1 hx)

include h1 in
lemma chart_h {x : Y C'} (hx : x ∈ W C') :
    TauCeti.openCellChart 1 (σ (edgeOf hx)) (h x) = TauCeti.openCellChart 1 (edgeOf hx) x := by
  rw [TauCeti.openCellChart_apply, h_of_mem_W h σ h1 hx]
  exact (map 1 _).left_inv (by rw [source_eq]; exact TauCeti.map_symm_mem_ball 1 (mem_edgeOf hx))

include h1 in
lemma side_h {x : Y C'} (hx : x ∈ W C') (hx' : h x ∈ W C) : side hx' = side hx := by
  unfold side coord
  rw [edgeOf_h h σ h1 hx hx', chart_h h σ h1 hx]

include h0 h1 in
lemma h_mem_U {x : Y C'} (hx : x ∈ U C') : h x ∈ U C := by
  by_cases hW : x ∈ W C'
  · show ((h x : Y C) : X) ∈ TauCeti.skeletonNeighborhood C 1
    rw [h_of_mem_W h σ h1 hW, TauCeti.map_mem_skeletonNeighborhood_iff _ (norm_chart_lt hW).le]
    exact half_le_norm_chart hW hx
  · have hP : (x : X) ∈ P0 C' := not_not.mp hW
    show ((h x : Y C) : X) ∈ TauCeti.skeletonNeighborhood C 1
    rw [h0 x hP]
    exact TauCeti.skeletonLT_subset_skeletonNeighborhood (C := C) 1 (τ ⟨x, hP⟩).2

include h0 h1 in
lemma τ_endP (e : cell C' 1) (s : Bool) : τ (endP e s) = endP (σ e) s := by
  apply Subtype.ext
  have := h0 (eY e (norm_pt s).le) (endP e s).2
  have e2 : (⟨(eY e (norm_pt s).le : X), (endP e s).2⟩ : P0 C') = endP e s := rfl
  rw [e2] at this
  rw [← this, h1]
  rfl

include h0 in
lemma h_mem_P0 {x : Y C'} (hx : (x : X) ∈ P0 C') : ((h x : Y C) : X) ∈ P0 C := by
  rw [h0 x hx]; exact (τ _).2

variable {D : Type} [Groupoid D] (vt : P0 C → D)

include h0 h1 in
lemma obj_h (x : Y C') : obj vt (h x) = obj (vt ∘ τ) x := by
  by_cases hW : x ∈ W C'
  · have hW' := h_mem_W h σ h1 hW
    rw [obj_of_mem_W vt hW', obj_of_mem_W (vt ∘ τ) hW, Function.comp_apply,
      τ_endP h σ τ h0 h1, edgeOf_h h σ h1 hW hW', side_h h σ h1 hW hW']
  · have hP : (x : X) ∈ P0 C' := not_not.mp hW
    rw [obj_of_mem_P0 vt (h_mem_P0 h τ h0 hP), obj_of_mem_P0 (vt ∘ τ) hP, Function.comp_apply]
    exact congrArg vt (Subtype.ext (h0 x hP))

variable (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))

/-- The transported edge morphisms. -/
noncomputable def edT (e : cell C' 1) :
    (vt ∘ τ) (endP e false) ⟶ (vt ∘ τ) (endP e true) :=
  eqToHom (congrArg vt (τ_endP h σ τ h0 h1 e false)) ≫ ed (σ e) ≫
    eqToHom (congrArg vt (τ_endP h σ τ h0 h1 e true)).symm

/-- `h` restricted to `U`. -/
noncomputable def hU : C(U C', U C) :=
  ⟨fun x => ⟨h x.1, h_mem_U h σ τ h0 h1 x.2⟩, (h.continuous.comp continuous_subtype_val).subtype_mk _⟩

/-- `h` restricted to `W`. -/
noncomputable def hWmap : C(W C', W C) :=
  ⟨fun x => ⟨h x.1, h_mem_W h σ h1 x.2⟩, (h.continuous.comp continuous_subtype_val).subtype_mk _⟩

lemma FU_natural :
    FundamentalGroupoid.map (hU h σ τ h0 h1) ⋙ FU vt = FU (vt ∘ τ) := by
  refine CategoryTheory.Functor.ext (fun x => obj_h h σ τ h0 h1 vt x.as.1) fun x y p => ?_
  rw [Functor.comp_map, FU_map, FU_map]
  simp only [eqToHom_trans]
  erw [eqToHom_trans]

lemma sideHom_edT (e : cell C' 1) (s : Bool) :
    sideHom (vt ∘ τ) (edT h σ τ h0 h1 vt ed) e s =
      eqToHom (congrArg vt (τ_endP h σ τ h0 h1 e false)) ≫ sideHom vt ed (σ e) s ≫
        eqToHom (congrArg vt (τ_endP h σ τ h0 h1 e s)).symm := by
  cases s
  · simp
  · rfl

lemma key_W {e1 e1' : cell C 1} {e e' : cell C' 1} {s1 s s1' s' : Bool} (he1 : e1 = σ e)
    (he1' : e1' = σ e') (hs1 : s1 = s) (hs1' : s1' = s') (hee : e = e') (h11 : e1 = e1')
    {a a' b b' : D} (ha : vt (endP e1 s1) = a) (hb : vt (endP e1' s1') = b)
    (ha' : (vt ∘ τ) (endP e s) = a') (hb' : (vt ∘ τ) (endP e' s') = b') (haa : a = a')
    (hbb : b = b') :
    inv (sideHom vt ed e1 s1 ≫ eqToHom ha) ≫
        eqToHom (congrArg (fun e => vt (endP e false)) h11) ≫ sideHom vt ed e1' s1' ≫
          eqToHom hb =
      eqToHom haa ≫ (inv (sideHom (vt ∘ τ) (edT h σ τ h0 h1 vt ed) e s ≫ eqToHom ha') ≫
        eqToHom (congrArg (fun e => (vt ∘ τ) (endP e false)) hee) ≫
          sideHom (vt ∘ τ) (edT h σ τ h0 h1 vt ed) e' s' ≫ eqToHom hb') ≫ eqToHom hbb.symm := by
  subst he1 he1' hs1 hs1' hee haa hbb ha' hb'
  rw [sideHom_edT, sideHom_edT]
  simp

lemma FW_natural :
    FundamentalGroupoid.map (hWmap h σ h1) ⋙ FW vt ed =
      FW (vt ∘ τ) (edT h σ τ h0 h1 vt ed) := by
  refine CategoryTheory.Functor.ext (fun x => obj_h h σ τ h0 h1 vt x.as.1) fun x y p => ?_
  induction p using Quotient.inductionOn with
  | h γ =>
    have hκ : edgeOf x.as.2 = edgeOf y.as.2 := eq_of_path isLocallyConstant_κW γ
    have E1 := edgeOf_h h σ h1 x.as.2 (hWmap h σ h1 x.as).2
    have E1' := edgeOf_h h σ h1 y.as.2 (hWmap h σ h1 y.as).2
    exact key_W h σ τ h0 h1 vt ed E1 E1'
      (side_h h σ h1 x.as.2 (hWmap h σ h1 x.as).2) (side_h h σ h1 y.as.2 (hWmap h σ h1 y.as).2)
      hκ ((E1.trans (congrArg σ hκ)).trans E1'.symm)
      (obj_of_mem_W vt (hWmap h σ h1 x.as).2).symm (obj_of_mem_W vt (hWmap h σ h1 y.as).2).symm
      (obj_of_mem_W (vt ∘ τ) x.as.2).symm (obj_of_mem_W (vt ∘ τ) y.as.2).symm
      (obj_h h σ τ h0 h1 vt x.as.1) (obj_h h σ τ h0 h1 vt y.as.1)

/-- **Naturality of the graph functor.** -/
theorem Ψ_natural :
    FundamentalGroupoid.map h ⋙ Ψ vt ed = Ψ (vt ∘ τ) (edT h σ τ h0 h1 vt ed) := by
  apply TauCeti.FundamentalGroupoid.eq_glueTwo
  · have e : FundamentalGroupoid.map (ContinuousMap.subtypeVal (U C')) ⋙
        FundamentalGroupoid.map h = FundamentalGroupoid.map (hU h σ τ h0 h1) ⋙
          FundamentalGroupoid.map (ContinuousMap.subtypeVal (U C)) := by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_comp]
      rfl
    rw [← Functor.assoc, e, Functor.assoc, Ψ,
      TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left, FU_natural]
  · have e : FundamentalGroupoid.map (ContinuousMap.subtypeVal (W C')) ⋙
        FundamentalGroupoid.map h = FundamentalGroupoid.map (hWmap h σ h1) ⋙
          FundamentalGroupoid.map (ContinuousMap.subtypeVal (W C)) := by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_comp]
      rfl
    rw [← Functor.assoc, e, Functor.assoc, Ψ,
      TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_right, FW_natural]

end Natural

/-! ### Postcomposition -/

section Comp

variable {D : Type} [Groupoid D] (vt : P0 C → D)
  (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true)) {D' : Type} [Groupoid D'] (H : D ⥤ D')

lemma obj_comp (x : Y C) : H.obj (obj vt x) = obj (H.obj ∘ vt) x := by
  unfold obj
  split <;> rfl

lemma sideHom_comp (e : cell C 1) (s : Bool) :
    sideHom (H.obj ∘ vt) (fun e => H.map (ed e)) e s = H.map (sideHom vt ed e s) := by
  cases s
  · simp
  · rfl

omit [Groupoid D] in
private lemma chainU {D : Type} [Groupoid D] {D' : Type} [Groupoid D'] (H : D ⥤ D')
    {p q p2 q2 : D} {P1 Q1 P2 Q2 : D'} (e1 : p = q) (hm : H.obj p = H.obj p2) (e2 : p2 = q2)
    (hx : H.obj q = Q1) (f1 : P1 = Q1) (hm' : P1 = P2) (f2 : P2 = Q2) (hy : Q2 = H.obj q2) :
    inv (H.map (eqToHom e1)) ≫ eqToHom hm ≫ H.map (eqToHom e2) =
      eqToHom hx ≫ (inv (eqToHom f1) ≫ eqToHom hm' ≫ eqToHom f2) ≫ eqToHom hy := by
  subst e1 e2 hx hy f1 hm'
  simp

omit [Groupoid D] in
private lemma chainW {D : Type} [Groupoid D] {D' : Type} [Groupoid D'] (H : D ⥤ D')
    {v1 w1 o1 v2 w2 o2 : D} {O1 O2 : D'} (S1 : v1 ⟶ w1) (S2 : v2 ⟶ w2) (ha : w1 = o1)
    (hb : w2 = o2) (hm hm' : H.obj v1 = H.obj v2) (hx : H.obj o1 = O1) (ha' : H.obj w1 = O1)
    (hb' : H.obj w2 = O2) (hy : O2 = H.obj o2) :
    inv (H.map (eqToHom ha)) ≫ inv (H.map S1) ≫ eqToHom hm ≫ H.map S2 ≫ H.map (eqToHom hb) =
      eqToHom hx ≫ inv (eqToHom ha') ≫ inv (H.map S1) ≫ eqToHom hm' ≫ H.map S2 ≫
        eqToHom hb' ≫ eqToHom hy := by
  subst ha hb hx hy
  simp

lemma FU_comp : FU vt ⋙ H = FU (H.obj ∘ vt) := by
  rw [FU, FU, codisc_comp]
  refine codisc_ext _ _ _ _ _ _ _ _ _ _ (fun x => obj_comp vt H x.1) fun x y γ => ?_
  exact chainU H _ _ _ _ _ _ _ _

lemma FW_comp : FW vt ed ⋙ H = FW (H.obj ∘ vt) (fun e => H.map (ed e)) := by
  rw [FW, FW, codisc_comp]
  refine codisc_ext _ _ _ _ _ _ _ _ _ _ (fun x => obj_comp vt H x.1) fun x y γ => ?_
  simp only [Function.comp_apply, sideHom_comp, Functor.map_comp, IsIso.inv_comp,
    Category.assoc]
  exact chainW H _ _ _ _ _ _ _ _ _ _

/-- **Postcomposing the graph functor.** -/
theorem Ψ_comp : Ψ vt ed ⋙ H = Ψ (H.obj ∘ vt) (fun e => H.map (ed e)) := by
  apply TauCeti.FundamentalGroupoid.eq_glueTwo
  · rw [← Functor.assoc, Ψ, TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left, FU_comp]
  · rw [← Functor.assoc, Ψ, TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_right,
      FW_comp]

end Comp

/-! ### Congruence -/

lemma Ψ_congr {D : Type} [Groupoid D] {vt vt' : P0 C → D} (hvt : ∀ p, vt p = vt' p)
    {ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true)}
    {ed' : ∀ e : cell C 1, vt' (endP e false) ⟶ vt' (endP e true)}
    (hed : ∀ e, ed e = eqToHom (hvt _) ≫ ed' e ≫ eqToHom (hvt _).symm) :
    Ψ vt ed = Ψ vt' ed' := by
  obtain rfl : vt = vt' := funext hvt
  obtain rfl : ed = ed' := funext fun e => by simpa using hed e
  rfl

end CDCompact.Bridge.Graph
