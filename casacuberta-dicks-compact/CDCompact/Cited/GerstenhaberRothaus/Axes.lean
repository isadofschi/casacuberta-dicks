/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Dec
import TauCeti.AlgebraicTopology.Cohomology.DegreeZero
import TauCeti.Topology.Category.TopCat.Monoidal

/-!
# Gerstenhaber–Rothaus: the axes lemma

For path-connected `X`, `Y` with `X` of finite rational type, every positive-degree class `z` of
`X × Y` agrees, modulo decomposables, with the sum of the pullbacks of its restrictions to the
two axes `X × {y₀}` and `{x₀} × Y`.

The Künneth theorem lands in cohomology computed with chain coefficients `𝟙 ⊗ 𝟙`; it is transported to
the coefficients `𝟙` of `HQ` by the coefficient change along `(λ_ 𝟙).inv` (`coefMap`), which is an
isomorphism and turns cross products into cups of projections
(`TauCeti.singularCup_fst_snd_eq_homologyMap_singularCross`).
-/

namespace CDCompact.GR

open CategoryTheory MonoidalCategory CartesianMonoidalCategory

/-- The unit class of `H⁰(X; ℚ)`. -/
noncomputable abbrev oneQ (X : TopCat.{0}) : HQ X 0 :=
  TopCat.singularCohomologyZeroOne (k := ℚ) X

theorem pb_oneQ {X Y : TopCat.{0}} (f : X ⟶ Y) : pb f 0 (oneQ Y) = oneQ X :=
  TauCeti.singularCohomologyMap_singularCohomologyZeroOne f

theorem cupQ_oneQ_right (X : TopCat.{0}) {p : ℕ} (h : p + 0 = p) (a : HQ X p) :
    cupQ X p 0 p h a (oneQ X) = a :=
  TopCat.singularCup_singularCohomologyZeroOne_right X h a

theorem cupQ_oneQ_left (X : TopCat.{0}) {q : ℕ} (h : 0 + q = q) (b : HQ X q) :
    cupQ X 0 q q h (oneQ X) b = b :=
  TopCat.singularCup_singularCohomologyZeroOne_left X h b

theorem eq_smul_oneQ {X : TopCat.{0}} [PathConnectedSpace X] (x₀ : X) (a : HQ X 0) :
    a = TauCeti.singularCohomologyZeroEval x₀ a • oneQ X :=
  TauCeti.eq_singularCohomologyZeroEval_smul_singularCohomologyZeroOne x₀ a

/-- The coefficient change `Hⁿ(X × Y; 𝟙 ⊗ 𝟙, 𝟙) ⟶ Hⁿ(X × Y; 𝟙, 𝟙)` along `(λ_ 𝟙).inv`. -/
noncomputable abbrev coefMap (X Y : TopCat.{0}) (n : ℕ) :
    (X ⊗ Y).singularCohomology (𝟙_ (ModuleCat.{0} ℚ) ⊗ 𝟙_ (ModuleCat.{0} ℚ)) ℚ
      (𝟙_ (ModuleCat.{0} ℚ)) n ⟶ HQ (X ⊗ Y) n :=
  HomologicalComplex.homologyMap
    ((TauCeti.ChainComplex.linearYonedaFunctor ℚ (𝟙_ (ModuleCat.{0} ℚ))).map
      (((SSet.chainComplexFunctor (ModuleCat.{0} ℚ)).map
        (λ_ (𝟙_ (ModuleCat.{0} ℚ))).inv).app (TopCat.toSSet.obj (X ⊗ Y))).op) n

theorem coefMap_surjective (X Y : TopCat.{0}) (n : ℕ) :
    Function.Surjective (coefMap X Y n) := by
  let e := ((SSet.chainComplexFunctor (ModuleCat.{0} ℚ)).mapIso
    (λ_ (𝟙_ (ModuleCat.{0} ℚ))).symm).app (TopCat.toSSet.obj (X ⊗ Y))
  let e' := (HomologicalComplex.homologyFunctor _ _ n).mapIso
    ((TauCeti.ChainComplex.linearYonedaFunctor ℚ (𝟙_ (ModuleCat.{0} ℚ))).mapIso e.op)
  have : IsIso (coefMap X Y n) := e'.isIso_hom
  exact (ConcreteCategory.bijective_of_isIso (coefMap X Y n)).2

theorem cupQ_fst_snd {X Y : TopCat.{0}} (p q n : ℕ) (h : p + q = n) (a : HQ X p)
    (b : HQ Y q) :
    cupQ (X ⊗ Y) p q n h (pb (fst X Y) p a) (pb (snd X Y) q b) =
      coefMap X Y n (TauCeti.singularCross ℚ X Y (λ_ (𝟙_ (ModuleCat.{0} ℚ))).hom p q n h a b) :=
  TauCeti.singularCup_fst_snd_eq_homologyMap_singularCross ℚ X Y _ _ p q n h a b

/-- The axes defect `z ↦ z − pr_X^* i_X^* z − pr_Y^* i_Y^* z`. -/
noncomputable def axesDefect (X Y : TopCat.{0}) (x₀ : X) (y₀ : Y) (d : ℕ) :
    HQ (X ⊗ Y) d →ₗ[ℚ] HQ (X ⊗ Y) d :=
  LinearMap.id - pb (fst X Y) d ∘ₗ pb (lift (𝟙 X) (TopCat.const y₀)) d
    - pb (snd X Y) d ∘ₗ pb (lift (TopCat.const x₀) (𝟙 Y)) d

theorem axesDefect_apply (X Y : TopCat.{0}) (x₀ : X) (y₀ : Y) (d : ℕ) (z : HQ (X ⊗ Y) d) :
    axesDefect X Y x₀ y₀ d z = z - pb (fst X Y) d (pb (lift (𝟙 X) (TopCat.const y₀)) d z)
      - pb (snd X Y) d (pb (lift (TopCat.const x₀) (𝟙 Y)) d z) := rfl

theorem pb_const_eq_zero {X Y : TopCat.{0}} (y : Y) {d : ℕ} (hd : d ≠ 0) (z : HQ Y d) :
    pb (TopCat.const (X := X) y) d z = 0 := by
  rw [pb_eq_zero_of_const _ ⟨y, fun _ => rfl⟩ hd, LinearMap.zero_apply]

/-- The axes lemma on a cup of projections. -/
theorem axesDefect_cupQ_fst_snd_mem_Dec (X Y : TopCat.{0}) [PathConnectedSpace X]
    [PathConnectedSpace Y] (x₀ : X) (y₀ : Y) {p q d : ℕ} (h : p + q = d) (hd : 0 < d)
    (a : HQ X p) (b : HQ Y q) :
    axesDefect X Y x₀ y₀ d (cupQ (X ⊗ Y) p q d h (pb (fst X Y) p a) (pb (snd X Y) q b)) ∈
      Dec (X ⊗ Y) d := by
  have h1 : pb (lift (𝟙 X) (TopCat.const y₀)) d
      (cupQ (X ⊗ Y) p q d h (pb (fst X Y) p a) (pb (snd X Y) q b)) =
      cupQ X p q d h a (pb (TopCat.const y₀) q b) := by
    rw [← cupQ_pb, ← pb_comp, ← pb_comp, lift_fst, lift_snd, pb_id]
  have h2 : pb (lift (TopCat.const x₀) (𝟙 Y)) d
      (cupQ (X ⊗ Y) p q d h (pb (fst X Y) p a) (pb (snd X Y) q b)) =
      cupQ Y p q d h (pb (TopCat.const x₀) p a) b := by
    rw [← cupQ_pb, ← pb_comp, ← pb_comp, lift_fst, lift_snd, pb_id]
  rw [axesDefect_apply, h1, h2]
  rcases Nat.eq_zero_or_pos q with hq | hq
  · subst hq
    have hp : p = d := h
    subst hp
    rw [eq_smul_oneQ y₀ b]
    simp only [map_smul, pb_oneQ, cupQ_oneQ_right, pb_const_eq_zero x₀ hd.ne', map_zero,
      LinearMap.zero_apply, smul_zero, sub_self, Submodule.zero_mem]
  rcases Nat.eq_zero_or_pos p with hp | hp
  · subst hp
    have hq' : q = d := by omega
    subst hq'
    rw [eq_smul_oneQ x₀ a]
    simp only [map_smul, LinearMap.smul_apply, pb_oneQ, cupQ_oneQ_left,
      pb_const_eq_zero y₀ hd.ne', map_zero, sub_zero, sub_self,
      Submodule.zero_mem]
  · simp only [pb_const_eq_zero y₀ hq.ne', pb_const_eq_zero x₀ hp.ne', map_zero,
      LinearMap.zero_apply, sub_zero]
    exact cupQ_mem_Dec _ h hp hq _ _

/-- The axes defect followed by the quotient by the decomposables. -/
noncomputable def decQuot (X Y : TopCat.{0}) (x₀ : X) (y₀ : Y) (d : ℕ) :
    HQ (X ⊗ Y) d ⟶ ModuleCat.of ℚ (HQ (X ⊗ Y) d ⧸ Dec (X ⊗ Y) d) :=
  ModuleCat.ofHom ((Dec (X ⊗ Y) d).mkQ ∘ₗ axesDefect X Y x₀ y₀ d)

theorem decQuot_apply (X Y : TopCat.{0}) (x₀ : X) (y₀ : Y) (d : ℕ) (z : HQ (X ⊗ Y) d) :
    decQuot X Y x₀ y₀ d z = Submodule.Quotient.mk (axesDefect X Y x₀ y₀ d z) := rfl

/-- **Axes lemma (N2).** -/
theorem sub_pb_axes_mem_Dec (X Y : TopCat.{0}) [PathConnectedSpace X] [PathConnectedSpace Y]
    (hX : FiniteTypeQ X) (x₀ : X) (y₀ : Y) {d : ℕ} (hd : 0 < d) (z : HQ (X ⊗ Y) d) :
    z - pb (fst X Y) d (pb (lift (𝟙 X) (TopCat.const y₀)) d z)
      - pb (snd X Y) d (pb (lift (TopCat.const x₀) (𝟙 Y)) d z) ∈ Dec (X ⊗ Y) d := by
  rw [← axesDefect_apply]
  have key : TopCat.singularCohomologyKunneth X Y (𝟙_ (ModuleCat.{0} ℚ))
      (𝟙_ (ModuleCat.{0} ℚ)) ℚ (λ_ (𝟙_ (ModuleCat.{0} ℚ))).hom d ≫ coefMap X Y d ≫
      decQuot X Y x₀ y₀ d = 0 := by
    refine GradedObject.Monoidal.tensorObj_ext _ _ fun p q h ↦
      ModuleCat.MonoidalCategory.tensor_ext fun a b ↦ ?_
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply, Limits.comp_zero, ModuleCat.hom_zero,
      LinearMap.zero_apply]
    erw [TopCat.singularCohomologyKunneth_ιTensorObj_tmul]
    rw [← cupQ_fst_snd, decQuot_apply, Submodule.Quotient.mk_eq_zero]
    exact axesDefect_cupQ_fst_snd_mem_Dec X Y x₀ y₀ h hd a b
  obtain ⟨z', rfl⟩ := coefMap_surjective X Y d z
  obtain ⟨t, rfl⟩ := (TopCat.singularCohomologyKunneth_bijective X Y d
    (fun p _ => hX p)).2 z'
  have := congrArg (fun φ => φ.hom t) key
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply, ModuleCat.hom_zero,
    LinearMap.zero_apply] at this
  rw [decQuot_apply] at this
  exact (Submodule.Quotient.mk_eq_zero _).1 this

end CDCompact.GR
