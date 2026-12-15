/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.GraphFunctor
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.Punctured

/-!
# Attaching the `2`-cells: functors out of `Π(X²)`

Let `Z = skeletonLT C 3` be the `2`-skeleton of a CW complex and `Y = skeletonLT C 2` its
`1`-skeleton. Let `Γ` be a group and `Ψ₂ : Π(Y) ⥤ SingleObj Γ` a functor that kills the attaching
circle of every `2`-cell `f`. That circle is `g_f ∘ (circle of radius 1/2)`, where
`g_f : V \ {0} → Y` is `z ↦ map 2 f (ν (L⁻¹ z))` and `ν y = y / ‖y‖`.

`TwoCells.Θ` is then a functor `Π(Z) ⥤ SingleObj Γ` extending `Ψ₂` (`TwoCells.Θ_restrict`). It
is glued (`TauCeti.FundamentalGroupoid.glueTwo`) from:
* `Π(r₂) ⋙ Ψ₂` on `A = skeletonNeighborhood C 2`, where `r₂` is the endpoint retraction onto `Y`;
* a codiscrete functor on the open `2`-cells `B`.

On `A ∩ B` they agree because `Π(g_f) ⋙ Ψ₂` is codiscrete (`Punctured.map_eq_of_gen`).
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory

noncomputable section

namespace CDCompact.Bridge.TwoCells

open Graph Punctured

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- The `2`-skeleton. -/
abbrev Z (C : Set X) [CWComplex C] : Set X := (skeletonLT C ((2 + 1 : ℕ) : ℕ∞) : Set X)

/-- The neighbourhood of the `1`-skeleton. -/
def A (C : Set X) [CWComplex C] : Set (Z C) := {z | (z : X) ∈ TauCeti.skeletonNeighborhood C 2}
/-- The open `2`-cells. -/
def B (C : Set X) [CWComplex C] : Set (Z C) := {z | (z : X) ∉ (skeletonLT C ((2 : ℕ) : ℕ∞) : Set X)}

lemma isClosed_Y2 : IsClosed (skeletonLT C ((2 : ℕ) : ℕ∞) : Set X) := by
  have h := TauCeti.isClosed_skeletonLT_union_iUnion_closedCell (C := C) 2 ∅
  simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, union_empty] at h
  exact h

lemma isOpen_B : IsOpen (B C) :=
  (isClosed_Y2.preimage continuous_subtype_val).isOpen_compl

lemma interior_A_union_interior_B : interior (A C) ∪ interior (B C) = univ := by
  refine eq_univ_of_forall fun x => ?_
  by_cases hx : (x : X) ∈ (skeletonLT C ((2 : ℕ) : ℕ∞) : Set X)
  · exact Or.inl (TauCeti.skeletonLT_subset_interior_skeletonNeighborhood (C := C) 2 hx)
  · right; rw [isOpen_B.interior_eq]; exact hx

lemma exists_cell {x : Z C} (hx : x ∈ B C) : ∃ f : cell C 2, (x : X) ∈ openCell 2 f := by
  have h : (x : X) ∈ (skeletonLT C ((2 + 1 : ℕ) : ℕ∞) : Set X) \ skeletonLT C ((2 : ℕ) : ℕ∞) :=
    ⟨x.2, hx⟩
  rw [TauCeti.skeletonLT_succ_diff_skeletonLT] at h
  exact mem_iUnion.mp h

/-- The `2`-cell containing a point of `B`. -/
def cellOf {x : Z C} (hx : x ∈ B C) : cell C 2 := Classical.choose (exists_cell hx)

lemma mem_cellOf {x : Z C} (hx : x ∈ B C) : (x : X) ∈ openCell 2 (cellOf hx) :=
  Classical.choose_spec (exists_cell hx)

lemma cellOf_eq {x : Z C} (hx : x ∈ B C) {f : cell C 2} (hf : (x : X) ∈ openCell 2 f) :
    cellOf hx = f := by
  by_contra h
  have := disjoint_openCell_of_ne (C := C) (n := 2) (m := 2) (i := cellOf hx) (j := f)
    (by simp [h])
  exact Set.disjoint_left.mp this (mem_cellOf hx) hf

/-- The label on `B`: the `2`-cell. -/
def κB (x : B C) : cell C 2 := cellOf x.2

lemma isLocallyConstant_κB : IsLocallyConstant (κB (C := C)) := by
  refine IsLocallyConstant.iff_isOpen_fiber.mpr fun f => ?_
  have hset : κB ⁻¹' {f} = (Subtype.val ⁻¹' (Subtype.val ⁻¹' openCell 2 f : Set (Z C)) :
      Set (B C)) := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, κB]
    exact ⟨fun h => h ▸ mem_cellOf x.2, fun h => cellOf_eq x.2 h⟩
  rw [hset]
  exact (TauCeti.isOpen_preimage_val_openCell (C := C) 2 subset_rfl f).preimage
    continuous_subtype_val

/-! ### The retraction onto the `1`-skeleton -/

/-- The endpoint retraction `A → Y`. -/
def ρA : C(A C, Y C) :=
  ⟨fun a => ⟨(TauCeti.skeletonNeighborhoodEndpoint C 2 a.1 : X),
    TauCeti.skeletonNeighborhoodEndpoint_mem a.1 a.2⟩,
    (continuous_subtype_val.comp ((TauCeti.skeletonNeighborhoodEndpoint C 2).continuous.comp
      continuous_subtype_val)).subtype_mk _⟩

/-- Normalization to the unit (sup-norm) sphere. -/
def ν (y : Fin 2 → ℝ) : Fin 2 → ℝ := ‖y‖⁻¹ • y

lemma norm_ν {y : Fin 2 → ℝ} (hy : y ≠ 0) : ‖ν y‖ = 1 := by
  rw [ν, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hy)]

lemma radialPush_one_eq {y : Fin 2 → ℝ} (hy : (2 : ℝ)⁻¹ ≤ ‖y‖) :
    TauCeti.radialPush 2⁻¹ 1 y = ν y := by
  have hpos : 0 < ‖y‖ := lt_of_lt_of_le (by norm_num) hy
  rw [TauCeti.radialPush_one, TauCeti.radialRetraction_def, ν, smul_smul,
    min_eq_right (by rw [div_le_one hpos]; exact hy)]
  congr 1
  field_simp

lemma ρA_eq {z : Z C} (hA : z ∈ A C) (hB : z ∈ B C) :
    ((ρA ⟨z, hA⟩ : Y C) : X) = map 2 (cellOf hB) (ν (TauCeti.openCellChart 2 (cellOf hB) z)) := by
  have hz : (z : X) = map 2 (cellOf hB) (TauCeti.openCellChart 2 (cellOf hB) z) := by
    rw [TauCeti.openCellChart_apply]; exact (TauCeti.map_map_symm 2 (mem_cellOf hB)).symm
  have hlt : ‖TauCeti.openCellChart 2 (cellOf hB) z‖ < 1 :=
    mem_ball_zero_iff.mp (TauCeti.map_symm_mem_ball 2 (mem_cellOf hB))
  have hH := TauCeti.skeletonNeighborhoodHomotopy_map (C := C) (n := 2) 1 (cellOf hB) hlt.le z hz
  rw [ContinuousMap.Homotopy.apply_one] at hH
  have hhalf : (2 : ℝ)⁻¹ ≤ ‖TauCeti.openCellChart 2 (cellOf hB) z‖ := by
    rw [← TauCeti.map_mem_skeletonNeighborhood_iff (cellOf hB) hlt.le, ← hz]; exact hA
  show ((TauCeti.skeletonNeighborhoodEndpoint C 2 z : Z C) : X) = _
  rw [hH, radialPush_one_eq hhalf]

/-! ### The punctured cells -/

lemma L_symm_ne_zero (z : ↥(V \ {0})) : L.symm (z : ℂ) ≠ 0 := fun h =>
  z.2.2 (by have := congrArg L h; simpa using this)

lemma continuous_νL : Continuous fun z : ↥(V \ {0}) => ν (L.symm (z : ℂ)) := by
  have hL : Continuous fun z : ↥(V \ {0}) => L.symm (z : ℂ) :=
    L.symm.continuous.comp continuous_subtype_val
  exact ((continuous_norm.comp hL).inv₀ fun z => norm_ne_zero_iff.mpr (L_symm_ne_zero z)).smul hL

lemma map_ν_mem (f : cell C 2) (z : ↥(V \ {0})) : map 2 f (ν (L.symm (z : ℂ))) ∈ Y C :=
  cellFrontier_subset_skeletonLT 2 f
    ⟨_, mem_sphere_zero_iff_norm.mpr (norm_ν (L_symm_ne_zero z)), rfl⟩

/-- The attaching map of a `2`-cell `f`, read on the punctured square: `z ↦ map 2 f (ν (L⁻¹ z))`. -/
def g (f : cell C 2) : C(↥(V \ {0}), Y C) :=
  ⟨fun z => ⟨map 2 f (ν (L.symm (z : ℂ))), map_ν_mem f z⟩,
    Continuous.subtype_mk ((continuousOn 2 f).comp_continuous continuous_νL fun z =>
      mem_closedBall_zero_iff.mpr (norm_ν (L_symm_ne_zero z)).le) _⟩

/-- The point of the punctured square corresponding to a point of `A` in the open cell `f`. -/
def wf (f : cell C 2) (z : Z C) (hz : (z : X) ∈ openCell 2 f) (hA : z ∈ A C) : ↥(V \ {0}) :=
  ⟨L (TauCeti.openCellChart 2 f z), by
    have hlt : ‖TauCeti.openCellChart 2 f z‖ < 1 := mem_ball_zero_iff.mp (TauCeti.map_symm_mem_ball 2 hz)
    have hhalf : (2 : ℝ)⁻¹ ≤ ‖TauCeti.openCellChart 2 f z‖ := by
      have hz' : (z : X) = map 2 f (TauCeti.openCellChart 2 f z) := by
        rw [TauCeti.openCellChart_apply]; exact (TauCeti.map_map_symm 2 hz).symm
      rw [← TauCeti.map_mem_skeletonNeighborhood_iff f hlt.le, ← hz']; exact hA
    refine ⟨by rw [mem_V]; simpa using hlt, fun h => ?_⟩
    have h0 : TauCeti.openCellChart 2 f z = 0 := by
      have := congrArg L.symm (mem_singleton_iff.mp h); simpa using this
    rw [h0, norm_zero] at hhalf; norm_num at hhalf⟩

lemma g_wf (f : cell C 2) (z : Z C) (hz : (z : X) ∈ openCell 2 f) (hA : z ∈ A C) (hB : z ∈ B C) :
    g f (wf f z hz hA) = ρA ⟨z, hA⟩ := by
  apply Subtype.ext
  rw [ρA_eq hA hB, cellOf_eq hB hz]
  simp [g, wf]

/-! ### The functors on the pieces -/

variable {Γ : Type} [Group Γ] (Ψ₂ : FundamentalGroupoid (Y C) ⥤ SingleObj Γ)
  (hkill : ∀ f : cell C 2, Ψ₂.map ((FundamentalGroupoid.map (g f)).map gen.asHom) = 𝟙 _)

/-- `Ψ₂` read on the punctured square of the cell `f`. -/
def Λ (f : cell C 2) : FundamentalGroupoid ↥(V \ {0}) ⥤ SingleObj Γ :=
  FundamentalGroupoid.map (g f) ⋙ Ψ₂

/-- A path from the base point `x0'` of the punctured square. -/
def δ (v : ↥(V \ {0})) : FundamentalGroupoid.mk x0' ⟶ FundamentalGroupoid.mk v :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath x0' v))

open Classical in
/-- The structure morphisms of the codiscrete functor on `B`. -/
def φB (z : B C) : SingleObj.star Γ ⟶ SingleObj.star Γ :=
  if hA : z.1 ∈ A C then (Λ Ψ₂ (κB z)).map (δ (wf (κB z) z.1 (mem_cellOf z.2) hA)) else 𝟙 _

lemma φB_eq (z : B C) (hA : z.1 ∈ A C) (f : cell C 2) (hf : κB z = f)
    (hz : (z.1 : X) ∈ openCell 2 f) : φB Ψ₂ z = (Λ Ψ₂ f).map (δ (wf f z.1 hz hA)) := by
  subst hf
  rw [φB, dif_pos hA]

/-- The functor on `A`. -/
def FA : FundamentalGroupoid (A C) ⥤ SingleObj Γ := FundamentalGroupoid.map ρA ⋙ Ψ₂

/-- The codiscrete functor on `B`. -/
def FB : FundamentalGroupoid (B C) ⥤ SingleObj Γ :=
  codisc κB isLocallyConstant_κB (fun _ => SingleObj.star Γ) (fun _ => SingleObj.star Γ) (φB Ψ₂)

/-! ### Agreement on `A ∩ B` -/

omit [T2Space X] [CWComplex C] in
lemma map_eq_of_pointwise {T : Type*} [TopologicalSpace T]
    (F : FundamentalGroupoid T ⥤ SingleObj Γ) {a b a' b' : T} (p : Path a b) (q : Path a' b')
    (h : ∀ t, p t = q t) :
    F.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)) =
      F.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk q)) := by
  have ha : a = a' := by simpa using h 0
  have hb : b = b' := by simpa using h 1
  subst ha hb
  have : p = q := Path.ext (funext h)
  rw [this]

/-- `ρA` on `A ∩ B`. -/
def ρAB : C(↥(A C ∩ B C), Y C) := ρA.comp (ContinuousMap.inclusion inter_subset_left)

/-- `A ∩ B → B`. -/
def iB : C(↥(A C ∩ B C), B C) := ContinuousMap.inclusion inter_subset_right

include hkill in
lemma Ψ₂_map_ρAB {x y : ↥(A C ∩ B C)} (γ : Path x y) (f : cell C 2)
    (hx : ((x : Z C) : X) ∈ openCell 2 f) :
    ∃ (hy : ((y : Z C) : X) ∈ openCell 2 f),
      Ψ₂.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
        (γ.map (ρAB (C := C)).continuous))) =
      inv ((Λ Ψ₂ f).map (δ (wf f x hx x.2.1))) ≫ (Λ Ψ₂ f).map (δ (wf f y hy y.2.1)) := by
  have hκ : ∀ t, κB (iB (γ t)) = f := fun t => by
    have h0 : κB (iB x) = f := cellOf_eq _ hx
    rw [← h0]
    exact (eq_of_path isLocallyConstant_κB ((γ.subpath 0 t).map (iB (C := C)).continuous)).symm.trans
      (by simp)
  have hγf : ∀ t, ((γ t : Z C) : X) ∈ openCell 2 f := fun t => hκ t ▸ mem_cellOf (iB (γ t)).2
  have hy : ((y : Z C) : X) ∈ openCell 2 f := γ.target ▸ hγf 1
  refine ⟨hy, ?_⟩
  let ℓ : Path (wf f x hx x.2.1) (wf f y hy y.2.1) :=
    { toFun := fun t => wf f (γ t) (hγf t) (γ t).2.1
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        exact L.continuous.comp ((TauCeti.openCellChart 2 f).continuousOn.comp_continuous
          (continuous_subtype_val.comp γ.continuous) hγf)
      source' := Subtype.ext (by simp only [wf]; rw [γ.source])
      target' := Subtype.ext (by simp only [wf]; rw [γ.target]) }
  have hcod := map_eq_of_gen (Λ Ψ₂ f) (hkill f)
    (δ (wf f x hx x.2.1) ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk ℓ))
    (δ (wf f y hy y.2.1))
  rw [Functor.map_comp] at hcod
  have hpt : Ψ₂.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
        (γ.map (ρAB (C := C)).continuous))) =
      (Λ Ψ₂ f).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk ℓ)) :=
    map_eq_of_pointwise Ψ₂ _ (ℓ.map (g f).continuous) fun t =>
      (g_wf f _ (hγf t) (γ t).2.1 (γ t).2.2).symm
  rw [hpt, ← hcod]
  simp

include hkill in
lemma FA_FB_agree :
    FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_left) ⋙ FA (C := C) Ψ₂ =
      FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_right) ⋙ FB Ψ₂ := by
  refine CategoryTheory.Functor.hext (fun _ => rfl) fun x y p => heq_of_eq ?_
  induction p using Quotient.inductionOn with
  | h γ =>
    obtain ⟨hy, h⟩ := Ψ₂_map_ρAB Ψ₂ hkill γ (κB (iB x.as)) (mem_cellOf _)
    change Ψ₂.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      (γ.map (ρAB (C := C)).continuous))) =
      (inv (φB (Γ := Γ) Ψ₂ (iB x.as)) ≫ eqToHom rfl ≫ φB (Γ := Γ) Ψ₂ (iB y.as) :
        SingleObj.star Γ ⟶ SingleObj.star Γ)
    have hκy : κB (iB y.as) = κB (iB x.as) := cellOf_eq _ hy
    rw [h, φB_eq Ψ₂ (iB x.as) x.as.2.1 _ rfl (mem_cellOf _),
      φB_eq Ψ₂ (iB y.as) y.as.2.1 (κB (iB x.as)) hκy hy]
    simp only [eqToHom_refl, Category.id_comp]
    rfl

/-- **The functor out of `Π(Z)`**, glued from `Π(r₂) ⋙ Ψ₂` on `A` and a codiscrete functor on
the open `2`-cells. -/
def Θ : FundamentalGroupoid (Z C) ⥤ SingleObj Γ :=
  TauCeti.FundamentalGroupoid.glueTwo interior_A_union_interior_B (FA Ψ₂) (FB Ψ₂)
    (FA_FB_agree Ψ₂ hkill)

/-- The inclusion of the `1`-skeleton into the `2`-skeleton. -/
def ι : C(Y C, Z C) :=
  ⟨fun y => ⟨y.1, skeletonLT_mono (C := C) (by norm_num) y.2⟩,
    continuous_subtype_val.subtype_mk _⟩

/-- The inclusion of the `1`-skeleton into `A`. -/
def ιA : C(Y C, A C) :=
  ⟨fun y => ⟨ι y, TauCeti.skeletonLT_subset_skeletonNeighborhood (C := C) 2 y.2⟩,
    ι.continuous.subtype_mk _⟩

lemma ρA_comp_ιA : (ρA (C := C)).comp ιA = ContinuousMap.id _ := by
  ext y
  show ((TauCeti.skeletonNeighborhoodEndpoint C 2 (ι y) : Z C) : X) = (y : X)
  rw [TauCeti.skeletonNeighborhoodEndpoint_apply_of_mem (ι y) y.2]
  rfl

/-- **`Θ` extends `Ψ₂`.** -/
theorem Θ_restrict : FundamentalGroupoid.map (ι (C := C)) ⋙ Θ Ψ₂ hkill = Ψ₂ := by
  have e : FundamentalGroupoid.map (ι (C := C)) =
      FundamentalGroupoid.map ιA ⋙ FundamentalGroupoid.map (ContinuousMap.subtypeVal (A C)) := by
    rw [← FundamentalGroupoid.map_comp]
    rfl
  rw [e, Functor.assoc, Θ, TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left, FA,
    ← Functor.assoc, ← FundamentalGroupoid.map_comp, ρA_comp_ιA, FundamentalGroupoid.map_id]
  rfl

end CDCompact.Bridge.TwoCells

end
