/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CombModelProof
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.GraphFaithful
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# `φZ` is an isomorphism for `2`-dimensional complexes

`Model.φZ Q v₀ hC : π₁(X², v₀) →* pi1 (M Q) v₀` is onto (`Model.φZ_surjective`). We
construct a left inverse `χ : pi1 (M Q) v₀ →* π₁(X², v₀)` when `DimLE C 2`:

* `liftM : FreeGroupoid (M Q) ⥤ Π(Y)` is T1's `lift₁` (vertices to vertices, edges to edge
  paths), read on the model `M Q` (same graph as `M₁ Q`); `J.F ⋙ liftM = lift₁` (`J_liftM`).
* `liftM ⋙ Π(ι)` kills every attaching walk of `M Q` (`ΦZ_loop`): the walk is `Ψ₁` of the attaching
  loop `αpath f`; `lift₁ ∘ Ψ₁` is conjugation by T1's unit `cmp`; and `αpath f` is null in `X²`
  since it factors through the characteristic map of `f` on the (convex) closed ball.
* Hence `liftM ⋙ Π(ι)` induces `χ` on `pi1 (M Q) v₀` (`χ`).
* `χ ∘ φZ = id` (`χ_φZ`): a loop in `X²` is homotopic to a loop `δ` in `X¹` (cellular compression,
  `TauCeti.exists_path_homotopic_skeletonLT`; this uses `DimLE C 2`), and
  `χ (φZ [δ]) = [lift₁ (Ψ₁ δ)] = [δ]`, again by the unit `cmp` (constant at vertices).

No van Kampen kernel theorem is needed.

Main results: `φZ_injective`, `φZ_bijective`, `pi1MulEquiv`, `pi1MulEquivC`, and
`simplyConnectedSpace_of_comb : Comb.SimplyConnected (M Q) → SimplyConnectedSpace C`.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory CDCompact CDCompact.Bridge
  CDCompact.Bridge.Graph

noncomputable section

namespace CDCompact.Bridge

open Pi1 Model

/-! ### Groupoid generalities -/

lemma conj_loop_eq {D : Type*} [Category D] {a : D} {m m' : a ⟶ a} (h : Conj m m') :
    m = m' := by
  obtain ⟨h₁, h₂, h⟩ := h
  simpa using h

lemma conj_loop_eq_id {D : Type*} [Category D] {a a' : D} {m : a ⟶ a} (h : Conj m (𝟙 a')) :
    m = 𝟙 a := by
  obtain ⟨h₁, h₂, h⟩ := h
  subst h₁
  simpa using h

lemma conj_inv_comp_comp {D : Type*} [Groupoid D] {a a' b b' : D} (u : a ⟶ a') (m : a ⟶ b)
    (w : b ⟶ b') (hu : ∃ h, u = eqToHom h) (hw : ∃ h, w = eqToHom h) :
    Conj (inv u ≫ m ≫ w) m := by
  obtain ⟨h₁, rfl⟩ := hu
  obtain ⟨h₂, rfl⟩ := hw
  subst h₁ h₂
  exact ⟨rfl, rfl, by simp⟩

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-! ### The attaching loops are null in the `2`-skeleton -/

section Disk

open TwoCells Punctured

/-- The closed unit ball of `ℝ²` (sup norm), the domain of the characteristic maps. -/
abbrev D2 : Set (Fin 2 → ℝ) := closedBall 0 1

instance : SimplyConnectedSpace D2 := by
  have := (convex_closedBall (0 : Fin 2 → ℝ) 1).contractibleSpace
    ⟨0, mem_closedBall_self zero_le_one⟩
  infer_instance

/-- The characteristic map of a `2`-cell, into the `2`-skeleton. -/
def chiZ (f : cell C 2) : C(D2, Z C) :=
  ⟨fun y => ⟨map 2 f y, closedCell_subset_skeletonLT 2 f ⟨y, y.2, rfl⟩⟩,
    Continuous.subtype_mk ((continuousOn 2 f).comp_continuous continuous_subtype_val
      fun y => y.2) _⟩

/-- The radial normalization of the punctured square, into the closed ball. -/
def gD : C(↥(V \ {0}), D2) :=
  ⟨fun z => ⟨ν (L.symm (z : ℂ)), mem_closedBall_zero_iff.mpr (norm_ν (L_symm_ne_zero z)).le⟩,
    continuous_νL.subtype_mk _⟩

lemma ι_comp_g (f : cell C 2) : (TwoCells.ι (C := C)).comp (g f) = (chiZ f).comp gD := rfl

/-- **The attaching loop of `f` is null in the `2`-skeleton.** -/
theorem map_ι_αpath (f : cell C 2) :
    (FundamentalGroupoid.map (TwoCells.ι (C := C))).map (ph (αpath f)) = 𝟙 _ := by
  have h2 : (FundamentalGroupoid.map gD).map gen.asHom = 𝟙 _ :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (gD x0') (gD x0')) _ _
  have h3 : (FundamentalGroupoid.map ((chiZ f).comp gD)).map gen.asHom = 𝟙 _ := by
    rw [FundamentalGroupoid.map_comp, Functor.comp_map, h2, CategoryTheory.Functor.map_id]
    rfl
  exact h3

end Disk

/-! ### The inverse functor on the model -/

variable {G : Type} [Group G] [MulAction G C] (Q : EqCW G C)

/-- T1's `lift₁`, on the free groupoid of the model `M Q` (same graph as `M₁ Q`). -/
def liftM : Quiver.FreeGroupoid (M Q).V ⥤ FundamentalGroupoid (Y C) :=
  Quiver.FreeGroupoid.lift (liftPre Q)

lemma J_liftM : (J Q).F ⋙ liftM Q = lift₁ Q := by
  refine Quiver.FreeGroupoid.lift_unique (liftPre Q) _ ?_
  refine Prefunctor.ext (fun _ => rfl) fun x y f => ?_
  obtain ⟨e, rfl, rfl⟩ := f
  show (liftM Q).map ((J Q).F.map ((Quiver.FreeGroupoid.of (M₁ Q).V).map ⟨e, rfl, rfl⟩)) = _
  erw [Comb.CombComplex.GMap.F_edge]
  exact lift_map_of (liftPre Q) (⟨e, rfl, rfl⟩ : (M Q).src e ⟶ (M Q).tgt e)

/-- The inverse functor, into the `2`-skeleton. -/
def ΦZ : Quiver.FreeGroupoid (M Q).V ⥤ FundamentalGroupoid (TwoCells.Z C) :=
  liftM Q ⋙ FundamentalGroupoid.map (TwoCells.ι (C := C))

/-- `lift₁ ∘ Ψ₁` is the identity up to `eqToHom`s and conjugation by T1's unit. -/
lemma lift₁_Ψ₁ {a b : FundamentalGroupoid (Y C)} (p : a ⟶ b) :
    Conj ((lift₁ Q).map ((Ψ₁ Q).map p)) (inv (Pi1.cmp a.as) ≫ p ≫ Pi1.cmp b.as) := by
  have h1 := Functor.congr_hom (Ψ₁_comp_lift₁ Q) p
  rw [Functor.comp_map] at h1
  have h2 : (Ψy (C := C)).map p = inv (Pi1.cmp a.as) ≫ p ≫ Pi1.cmp b.as := by
    rw [cmp_nat p, IsIso.inv_hom_id_assoc]
  rw [h1, h2]
  exact (Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)

/-- **The attaching walks die under `ΦZ`.** -/
theorem ΦZ_loop (σ : cell C 2) : (ΦZ Q).map ((M Q).loop σ) = 𝟙 _ := by
  obtain ⟨hx, hl, hend, heq⟩ := sec_rep Q σ
  have hw : (J Q).F.map ((M₁ Q).wh (sec Q σ).1 (sec Q σ).2 hl (sec Q σ).1 hend) =
      (M Q).loop σ := J_Fm_wh Q _ _ hl _ hend
  set w₁ := (M₁ Q).wh (sec Q σ).1 (sec Q σ).2 hl (sec Q σ).1 hend
  have c1 : Conj ((liftM Q).map ((J Q).F.map w₁)) ((lift₁ Q).map w₁) := by
    have := Functor.congr_hom (J_liftM Q) w₁
    rw [Functor.comp_map] at this
    rw [this]
    exact (Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)
  have c2 : Conj w₁ ((Ψ₁ Q).map (ph (αpath σ))) := by
    rw [heq]
    exact ((Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)).symm
  have c3 := (c1.trans (Conj.map (lift₁ Q) c2)).trans (lift₁_Ψ₁ Q (ph (αpath σ)))
  have c4 := Conj.map (FundamentalGroupoid.map (TwoCells.ι (C := C))) c3
  rw [Functor.map_comp, Functor.map_comp, map_ι_αpath, Category.id_comp, Functor.map_inv,
    IsIso.inv_hom_id] at c4
  rw [← hw]
  exact conj_loop_eq_id c4

/-! ### The left inverse `χ` -/

variable (v₀ : (M Q).V)

lemma ΦZ_obj : (ΦZ Q).obj (Comb.CombComplex.vtx (M Q) v₀) = FundamentalGroupoid.mk (z₀ Q v₀) :=
  rfl

/-- A vertex-group element, as a morphism. -/
def hm (w : Comb.CombComplex.graphPi1 (M Q) v₀) :
    Comb.CombComplex.vtx (M Q) v₀ ⟶ Comb.CombComplex.vtx (M Q) v₀ := w

lemma hm_one : hm Q v₀ 1 = 𝟙 _ := rfl

lemma hm_mul (w₁ w₂ : Comb.CombComplex.graphPi1 (M Q) v₀) :
    hm Q v₀ (w₁ * w₂) = hm Q v₀ w₂ ≫ hm Q v₀ w₁ := rfl

/-- The map on vertex groups. -/
def η : Comb.CombComplex.graphPi1 (M Q) v₀ →* FundamentalGroup (TwoCells.Z C) (z₀ Q v₀) where
  toFun w := .of ((ΦZ Q).map (hm Q v₀ w))
  map_one' := by
    ext
    show (ΦZ Q).map (hm Q v₀ 1) = 𝟙 _
    rw [hm_one, CategoryTheory.Functor.map_id]
  map_mul' w₁ w₂ := by
    ext
    show (ΦZ Q).map (hm Q v₀ (w₁ * w₂)) = (ΦZ Q).map (hm Q v₀ w₂) ≫ (ΦZ Q).map (hm Q v₀ w₁)
    rw [hm_mul, Functor.map_comp]

lemma η_apply (w : Comb.CombComplex.graphPi1 (M Q) v₀) :
    (η Q v₀ w).asHom = (ΦZ Q).map (hm Q v₀ w) := rfl

lemma relSet_le_ker : Subgroup.normalClosure (Comb.CombComplex.relSet (M Q) v₀) ≤ (η Q v₀).ker := by
  refine Subgroup.normalClosure_le_normal ?_
  intro r hr
  obtain ⟨σ, p, hr⟩ := hr
  rw [SetLike.mem_coe, MonoidHom.mem_ker]
  ext
  rw [η_apply]
  show (ΦZ Q).map (hm Q v₀ r) = 𝟙 _
  rw [hr]
  show (ΦZ Q).map (p ≫ (M Q).loop σ ≫ Groupoid.inv p) = 𝟙 _
  erw [Functor.map_comp, Functor.map_comp, ΦZ_loop, Category.id_comp, Groupoid.inv_eq_inv,
    Functor.map_inv, IsIso.hom_inv_id]

/-- **The left inverse of `φZ`.** -/
def χ : Comb.CombComplex.pi1 (M Q) v₀ →* FundamentalGroup (TwoCells.Z C) (z₀ Q v₀) :=
  QuotientGroup.lift _ (η Q v₀) (relSet_le_ker Q v₀)

/-! ### Compression into the `1`-skeleton -/

/-- **Every loop of `X²` at a vertex is homotopic to a loop of `X¹`** (`DimLE C 2`). -/
lemma exists_loop_Y (hdim : DimLE C 2) (γ : FundamentalGroup (TwoCells.Z C) (z₀ Q v₀)) :
    ∃ δ : Path (vpt v₀) (vpt v₀),
      γ = .of ((FundamentalGroupoid.map (TwoCells.ι (C := C))).map (ph δ)) := by
  have hZ : (TwoCells.Z C : Set X) = C :=
    TauCeti.skeletonLT_eq_complex_of_isEmpty_cell (C := C) 3 fun m hm => hdim m (by omega)
  have hYC : (Y C : Set X) ⊆ C := (skeletonLT C _).subset_complex
  let i₁ : C(TwoCells.Z C, C) := ⟨fun z => ⟨z.1, hZ.le z.2⟩, continuous_subtype_val.subtype_mk _⟩
  let i₂ : C(C, TwoCells.Z C) := ⟨fun z => ⟨z.1, hZ.ge z.2⟩, continuous_subtype_val.subtype_mk _⟩
  obtain ⟨γ⟩ := γ
  induction γ using Quotient.inductionOn with
  | h p =>
  let p' : Path (inclusion hYC (vpt v₀)) (inclusion hYC (vpt v₀)) :=
    (p.map i₁.continuous).cast (Subtype.ext rfl) (Subtype.ext rfl)
  obtain ⟨δ, hδ⟩ := TauCeti.exists_path_homotopic_skeletonLT (C := C) (n := 1) one_pos rfl hYC p'
  refine ⟨δ, ?_⟩
  have h1 : Path.Homotopic (δ.map (TwoCells.ι (C := C)).continuous) p := hδ.map i₂
  exact congrArg End.of (Quotient.sound h1).symm

/-! ### `χ ∘ φZ = id` -/

lemma conn_eq (hC : ∀ a b : C, Joined a b) (v : (M Q).V) (h : v = v₀) :
    conn Q v₀ hC v = eqToHom (congrArg (Comb.CombComplex.vtx (M Q)) h.symm) := by
  subst h
  rw [conn_self]
  rfl

lemma conj_tether {D : Type*} [Groupoid D] (hC : ∀ a b : C, Joined a b)
    (F : Quiver.FreeGroupoid (M Q).V ⥤ D) (y : (M Q).V) (hy : y = v₀)
    (m : Comb.CombComplex.vtx (M Q) y ⟶ Comb.CombComplex.vtx (M Q) y) :
    Conj (F.map (conn Q v₀ hC y ≫ m ≫ Groupoid.inv (conn Q v₀ hC y))) (F.map m) := by
  subst hy
  rw [conn_self, Groupoid.inv_eq_inv]
  simpa using Conj.refl (F.map m)

lemma cmp_vpt (v : cell C 0) : ∃ h, Pi1.cmp (vpt v) = eqToHom h := by
  have hW : ¬ (vpt v ∈ W C) := fun h => h (TauCeti.zeroCellPoint C v).2
  exact ⟨_, by rw [Pi1.cmp, dif_neg hW]⟩

theorem χ_φZ (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b)
    (γ : FundamentalGroup (TwoCells.Z C) (z₀ Q v₀)) : χ Q v₀ (φZ Q v₀ hC γ) = γ := by
  obtain ⟨δ, rfl⟩ := exists_loop_Y Q v₀ hdim γ
  set c := conn Q v₀ hC
  -- `φZ [δ] = [c ≫ J Ψ₁ δ ≫ c⁻¹]`
  have hΘ := Functor.congr_hom (TwoCells.Θ_restrict (Ψ₂ Q v₀ c) (hkill Q v₀ c)) (ph δ)
  have hφ : φZ Q v₀ hC (.of ((FundamentalGroupoid.map (TwoCells.ι (C := C))).map (ph δ))) =
      toG ((Ψ₂ Q v₀ c).map (ph δ)) :=
    Conj.eq_singleObj ⟨_, _, hΘ⟩
  rw [hφ]
  have ha : Comb.CombComplex.objV ((J Q).F.obj ((Ψ₁ Q).obj (FundamentalGroupoid.mk (vpt v₀)))) =
      v₀ := by
    exact congrArg (fun a => Comb.CombComplex.objV ((J Q).F.obj a)) (Ψ₁_obj_vpt Q v₀)
  set m := (J Q).F.map ((Ψ₁ Q).map (ph δ))
  show χ Q v₀ (QuotientGroup.mk (Comb.CombComplex.tl c m)) = _
  rw [χ, QuotientGroup.lift_mk]
  apply End.ext
  rw [η_apply]
  -- `ΦZ (J Ψ₁ δ) = Π(ι) (lift₁ Ψ₁ δ) ~ Π(ι) δ`
  have c1 : Conj ((liftM Q).map m) ((lift₁ Q).map ((Ψ₁ Q).map (ph δ))) := by
    have := Functor.congr_hom (J_liftM Q) ((Ψ₁ Q).map (ph δ))
    rw [Functor.comp_map] at this
    show Conj ((liftM Q).map ((J Q).F.map ((Ψ₁ Q).map (ph δ)))) _
    rw [this]
    exact (Conj.eqToHom_left _ _).trans (Conj.eqToHom_right _ _)
  have c2 := (c1.trans (lift₁_Ψ₁ Q (ph δ))).trans
    (conj_inv_comp_comp _ _ _ (cmp_vpt v₀) (cmp_vpt v₀))
  have c3 := Conj.map (FundamentalGroupoid.map (TwoCells.ι (C := C))) c2
  have c0 : Conj ((ΦZ Q).map (hm Q v₀ (Comb.CombComplex.tl c m))) ((ΦZ Q).map m) :=
    conj_tether Q v₀ hC (ΦZ Q) _ ha m
  exact conj_loop_eq (c0.trans c3)

/-! ### Main results -/

/-- **`φZ` is injective** for a `2`-dimensional path-connected complex. -/
theorem φZ_injective (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b) :
    Function.Injective (φZ Q v₀ hC) :=
  Function.LeftInverse.injective (χ_φZ Q v₀ hdim hC)

/-- **`φZ` is bijective.** -/
theorem φZ_bijective (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b) :
    Function.Bijective (φZ Q v₀ hC) :=
  ⟨φZ_injective Q v₀ hdim hC, φZ_surjective Q v₀ hC⟩

/-- **`π₁(X², v₀) ≃* pi1 (M Q) v₀`.** -/
def pi1MulEquiv (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b) :
    FundamentalGroup (TwoCells.Z C) (z₀ Q v₀) ≃* Comb.CombComplex.pi1 (M Q) v₀ :=
  MulEquiv.ofBijective (φZ Q v₀ hC) (φZ_bijective Q v₀ hdim hC)

/-- **`π₁(C, v₀) ≃* pi1 (M Q) v₀`**, at the point `ιC v₀ : C`. -/
def pi1MulEquivC (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b) :
    FundamentalGroup C (ιC v₀) ≃* Comb.CombComplex.pi1 (M Q) v₀ := by
  have hZ : (TwoCells.Z C : Set X) = C :=
    TauCeti.skeletonLT_eq_complex_of_isEmpty_cell (C := C) 3 fun m hm => hdim m (by omega)
  let e : C ≃ₜ TwoCells.Z C := Homeomorph.setCongr hZ.symm
  have he : e (ιC v₀) = z₀ Q v₀ := rfl
  exact (FundamentalGroup.homeomorphMulEquivOfEq e he).trans (pi1MulEquiv Q v₀ hdim hC)

/-- **A combinatorially simply connected model gives a simply connected space.** -/
theorem simplyConnectedSpace_of_comb (hdim : DimLE C 2) (hC : ∀ a b : C, Joined a b)
    (hM : CDCompact.Comb.SimplyConnected (M Q)) : SimplyConnectedSpace C := by
  obtain ⟨⟨⟨v₀⟩, -⟩, hπ⟩ := hM
  have := hπ v₀
  have : Subsingleton (FundamentalGroup C (ιC v₀)) :=
    (pi1MulEquivC Q v₀ hdim hC).injective.subsingleton
  have : PathConnectedSpace C := ⟨⟨ιC v₀⟩, hC⟩
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x γ => ?_⟩
  have : Subsingleton (FundamentalGroup C x) :=
    (FundamentalGroup.fundamentalGroupMulEquivOfPath (hC (ιC v₀) x).somePath).symm.injective.subsingleton
  have h : (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk γ) : FundamentalGroup C x) =
      FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (Path.refl x)) := Subsingleton.elim _ _
  exact Quotient.exact (congrArg End.asHom h)

end CDCompact.Bridge

end
