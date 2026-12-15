/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Rim.Statement
import Mathlib.RepresentationTheory.Basic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Flat.Basic
import Mathlib.LinearAlgebra.DirectSum.Finsupp
import Mathlib.RingTheory.Coprime.Lemmas
import CDCompact.Shared.Algebra.Module.Projective
import TauCeti.LinearAlgebra.FreeModule.PID
import TauCeti.RepresentationTheory.AsModule
import TauCeti.RepresentationTheory.Intertwining
import CDCompact.Cited.Swan.Main
import CDCompact.Shared.RepresentationTheory.Free

/-!
# [OS02, Prop. C.3] from Swan's theorem

`osPropC3`: for finite `G` and finitely generated projective
`ℤ[G]`-modules `P, P'`, the diagonal tensor product `P ⊗_ℤ P'` is stably free.

Route ([OS02, Prop. C.3]):
* `mrep X` (Mathlib's `Representation.ofModule' X`): a `ℤ[G]`-module `X` as a representation on
  itself; `T G X X'` is the diagonal tensor product of two `ℤ[G]`-modules, `tmap` its
  functoriality.
* `free_T_left`: if `X` is `ℤ[G]`-free and `X'` is `ℤ`-free, `X ⊗ X'` is `ℤ[G]`-free. Proof: the
  untwisting `single i (single h n) ⊗ p ↦ single i (single h n) ⊗ h⁻¹ p` (`untw`) turns the
  diagonal action on `(ι →₀ ℤ[G]) ⊗ X'` into the action on the left factor only.
* `zfree`: projective `ℤ[G]`-modules are `ℤ`-free (submodules of free `ℤ`-modules are free).
* `proj_T`: `X ⊗ X'` is projective for `X` projective (retract of `(X →₀ ℤ[G]) ⊗ X'`).
* `z_surj`, `z_ker`, `z_inj`: for `F ⊆ X`, `F' ⊆ X'` with `m X ⊆ F`, `m' X' ⊆ F'`, `(m, m') = 1`,
  the sequence `0 → F ⊗ F' → (X ⊗ F') ⊕ (F ⊗ X') → X ⊗ X' → 0` is exact (over `ℤ`).
* `stablyFree_of_sub`: splitting this sequence gives `(X ⊗ X') ⊕ (F ⊗ F') ≅ (X ⊗ F') ⊕ (F ⊗ X')`.
* Swan supplies free `F`, `F'` of coprime finite indices.
-/

open TensorProduct

open TauCeti.Representation (asModuleLinearEquivOfEquiv)

/- On `Finsupp`s and tensor products, prefer their own `ℤ`-module structures; the generic one
is only used on bare additive groups (where it is the only one). -/
attribute [local instance 10] AddCommGroup.toIntModule
attribute [local instance 2000] CommSemiring.toSemiring

namespace CDCompact.OSAlgebra

variable {G : Type} [Group G]

/-! ### Modules as representations -/

/-- A `ℤ[G]`-module `X` as a representation on itself: `g` acts by `of g`. -/
local notation "mrep" => Representation.ofModule' (k := ℤ) (G := G)

/-- The diagonal tensor product of two `ℤ[G]`-modules, as a `ℤ[G]`-module. -/
abbrev T (G : Type) [Group G] (X X' : Type) [AddCommGroup X] [Module (MonoidAlgebra ℤ G) X]
    [AddCommGroup X'] [Module (MonoidAlgebra ℤ G) X'] : Type :=
  ((Representation.ofModule' (k := ℤ) (G := G) X).tprod
    (Representation.ofModule' (k := ℤ) (G := G) X')).asModule

/-! ### Functoriality of `T` -/

section Tmap

variable {X X' Y Y' : Type} [AddCommGroup X] [Module (MonoidAlgebra ℤ G) X] [AddCommGroup X']
  [Module (MonoidAlgebra ℤ G) X'] [AddCommGroup Y] [Module (MonoidAlgebra ℤ G) Y] [AddCommGroup Y']
  [Module (MonoidAlgebra ℤ G) Y']

/-- The underlying `ℤ`-linear map. -/
noncomputable def zlin (f : X →ₗ[MonoidAlgebra ℤ G] Y) : X →ₗ[ℤ] Y :=
  f.toAddMonoidHom.toIntLinearMap

lemma zlin_apply (f : X →ₗ[MonoidAlgebra ℤ G] Y) (x : X) : zlin f x = f x := rfl

lemma zlin_id : zlin (LinearMap.id : X →ₗ[MonoidAlgebra ℤ G] X) = LinearMap.id := rfl

lemma zlin_mrep (f : X →ₗ[MonoidAlgebra ℤ G] Y) (g : G) (x : X) :
    zlin f (mrep X g x) = mrep Y g (zlin f x) :=
  f.map_smul _ _

/-- `f ⊗ f'` on diagonal tensor products. -/
noncomputable def tmap (f : X →ₗ[MonoidAlgebra ℤ G] Y) (f' : X' →ₗ[MonoidAlgebra ℤ G] Y') :
    T G X X' →ₗ[MonoidAlgebra ℤ G] T G Y Y' :=
  Representation.IntertwiningMap.equivLinearMapAsModule _ _
    ((TensorProduct.map (zlin f) (zlin f')).intertwiningMap_of_isIntertwiningMap
      ((mrep X).tprod (mrep X')) ((mrep Y).tprod (mrep Y')) (fun g v => LinearMap.congr_fun
    (TensorProduct.ext' fun x y => by simp [Representation.tprod_apply, zlin_apply] :
      TensorProduct.map (zlin f) (zlin f') ∘ₗ ((mrep X).tprod (mrep X')) g =
        ((mrep Y).tprod (mrep Y')) g ∘ₗ TensorProduct.map (zlin f) (zlin f')) v))

lemma tmap_apply (f : X →ₗ[MonoidAlgebra ℤ G] Y) (f' : X' →ₗ[MonoidAlgebra ℤ G] Y')
    (z : T G X X') : tmap f f' z = TensorProduct.map (zlin f) (zlin f') z := rfl

lemma tmap_tmap {Z Z' : Type} [AddCommGroup Z] [Module (MonoidAlgebra ℤ G) Z] [AddCommGroup Z']
    [Module (MonoidAlgebra ℤ G) Z'] (f : Y →ₗ[MonoidAlgebra ℤ G] Z)
    (f' : Y' →ₗ[MonoidAlgebra ℤ G] Z') (g : X →ₗ[MonoidAlgebra ℤ G] Y)
    (g' : X' →ₗ[MonoidAlgebra ℤ G] Y') (z : X ⊗[ℤ] X') :
    tmap f f' (tmap g g' z) = tmap (f ∘ₗ g) (f' ∘ₗ g') z := by
  change TensorProduct.map _ _ (TensorProduct.map _ _ z) = TensorProduct.map _ _ z
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
  rfl

end Tmap

/-! ### The free `ℤ[G]`-module and the untwisting -/
section Untwist

variable {ι X : Type} [AddCommGroup X]

/-- Linear maps out of `(ι →₀ ℤ[G]) ⊗ X` agree if they agree on `single i (single h 1) ⊗ p`. -/
private lemma tens_ext {N : Type} [AddCommMonoid N] [Module ℤ N]
    {f₁ f₂ : (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] X →ₗ[ℤ] N}
    (H : ∀ i h p, f₁ (Finsupp.single i (MonoidAlgebra.single h (1 : ℤ)) ⊗ₜ p) =
      f₂ (Finsupp.single i (MonoidAlgebra.single h (1 : ℤ)) ⊗ₜ p)) : f₁ = f₂ := by
  apply TensorProduct.ext'
  intro x p
  induction x using Finsupp.induction_linear with
  | zero => rw [zero_tmul, map_zero, map_zero]
  | add a b ha hb => rw [add_tmul, map_add, map_add, ha, hb]
  | single i r =>
    induction r using MonoidAlgebra.induction_linear with
    | zero => rw [Finsupp.single_zero, zero_tmul, map_zero, map_zero]
    | add a b ha hb => rw [Finsupp.single_add, add_tmul, map_add, map_add, ha, hb]
    | single h n =>
      have key := LinearMap.ext_ring (f := f₁ ∘ₗ (TensorProduct.mk ℤ _ X).flip p ∘ₗ
          Finsupp.lsingle i ∘ₗ MonoidAlgebra.lsingle (R := ℤ) (S := ℤ) h)
        (g := f₂ ∘ₗ (TensorProduct.mk ℤ _ X).flip p ∘ₗ
          Finsupp.lsingle i ∘ₗ MonoidAlgebra.lsingle (R := ℤ) (S := ℤ) h) (H i h p)
      exact LinearMap.congr_fun key n

/-- The untwisting: `single i (single h n) ⊗ p ↦ single i (single h n) ⊗ φ h p`. -/
noncomputable def untw (φ : G → (X →ₗ[ℤ] X)) :
    (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] X →ₗ[ℤ] (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] X :=
  TensorProduct.lift (Finsupp.lsum ℤ fun i =>
    Finsupp.lsum ℤ (fun h => LinearMap.toSpanSingleton ℤ _
      ((TensorProduct.mk ℤ _ X (Finsupp.single i (MonoidAlgebra.single h (1 : ℤ)))) ∘ₗ φ h)) ∘ₗ
      (MonoidAlgebra.coeffLinearEquiv ℤ).toLinearMap)

lemma untw_tmul (φ : G → (X →ₗ[ℤ] X)) (i : ι) (h : G) (p : X) :
    untw φ (Finsupp.single i (MonoidAlgebra.single h (1 : ℤ)) ⊗ₜ p) =
      Finsupp.single i (MonoidAlgebra.single h (1 : ℤ)) ⊗ₜ φ h p := by
  simp [untw]

lemma untw_comp (φ ψ : G → (X →ₗ[ℤ] X)) :
    untw (ι := ι) φ ∘ₗ untw ψ = untw (fun h => φ h ∘ₗ ψ h) :=
  tens_ext fun i h p => by simp only [LinearMap.comp_apply, untw_tmul]

lemma untw_id : untw (G := G) (ι := ι) (fun _ => (LinearMap.id : X →ₗ[ℤ] X)) = LinearMap.id :=
  tens_ext fun i h p => by simp only [untw_tmul, LinearMap.id_apply]

/-- The untwisting equivalence for a representation `ρ'`. -/
noncomputable def untwEquiv (ρ' : Representation ℤ G X) :
    (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] X ≃ₗ[ℤ] (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] X :=
  LinearEquiv.ofLinearMap (untw fun h => ρ' h⁻¹) (untw fun h => ρ' h)
    (by
      rw [untw_comp, ← untw_id]
      congr 1; funext h
      rw [← Module.End.mul_eq_comp, ← map_mul, inv_mul_cancel, map_one]; rfl)
    (by
      rw [untw_comp, ← untw_id]
      congr 1; funext h
      rw [← Module.End.mul_eq_comp, ← map_mul, mul_inv_cancel, map_one]; rfl)

lemma untwEquiv_apply (ρ' : Representation ℤ G X) (z : (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] X) :
    untwEquiv ρ' z = untw (fun h => ρ' h⁻¹) z := rfl

lemma untwEquiv_comm (ρ' : Representation ℤ G X) (g : G) :
    (untwEquiv (ι := ι) ρ').toLinearMap ∘ₗ ((Representation.free ℤ G ι).tprod ρ') g =
      ((Representation.free ℤ G ι).tprod (Representation.trivial ℤ G X)) g ∘ₗ
        (untwEquiv (ι := ι) ρ').toLinearMap := by
  refine tens_ext fun i h p => ?_
  have hρ : ρ' (g * h)⁻¹ (ρ' g p) = ρ' h⁻¹ p := by
    rw [← Module.End.mul_apply, ← map_mul, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, untwEquiv_apply, Representation.tprod_apply,
    TensorProduct.map_tmul, Representation.free_single_single, untw_tmul, hρ,
    Representation.trivial_apply]

end Untwist

/-- `(ι →₀ ℤ[G]) ⊗ (κ →₀ ℤ) ≅ (ι × κ →₀ ℤ[G])`. -/
noncomputable def ffinEquiv (ι κ : Type) :
    (ι →₀ MonoidAlgebra ℤ G) ⊗[ℤ] (κ →₀ ℤ) ≃ₗ[ℤ] (ι × κ →₀ MonoidAlgebra ℤ G) :=
  finsuppTensorFinsupp ℤ ℤ (MonoidAlgebra ℤ G) ℤ ι κ ≪≫ₗ
    Finsupp.mapRange.linearEquiv (TensorProduct.rid ℤ (MonoidAlgebra ℤ G))

lemma ffinEquiv_comm (ι κ : Type) (g : G) :
    (ffinEquiv ι κ).toLinearMap ∘ₗ
        ((Representation.free ℤ G ι).tprod (Representation.trivial ℤ G (κ →₀ ℤ))) g =
      (Representation.free ℤ G (ι × κ)) g ∘ₗ (ffinEquiv ι κ).toLinearMap := by
  apply TensorProduct.ext'
  intro x y
  induction x using Finsupp.induction_linear with
  | zero => rw [zero_tmul, map_zero, map_zero]
  | add a b ha hb => rw [add_tmul, map_add, map_add, ha, hb]
  | single i r =>
    induction y using Finsupp.induction_linear with
    | zero => rw [tmul_zero, map_zero, map_zero]
    | add a b ha hb => rw [tmul_add, map_add, map_add, ha, hb]
    | single k n =>
      simp only [LinearMap.comp_apply, Representation.tprod_apply, TensorProduct.map_tmul,
        Representation.finsupp_single, Representation.trivial_apply, ffinEquiv,
        LinearEquiv.coe_coe, LinearEquiv.trans_apply, finsuppTensorFinsupp_single,
        Finsupp.mapRange.linearEquiv_apply, Finsupp.mapRange_single, TensorProduct.rid_tmul,
        map_zsmul]

/-! ### Freeness of diagonal tensor products -/

section Free

variable {X X' : Type} [AddCommGroup X] [Module (MonoidAlgebra ℤ G) X] [AddCommGroup X']
  [Module (MonoidAlgebra ℤ G) X']

/-- **[OS02, Prop. C.3 (i)]**: `ℤ[G]`-free `⊗` `ℤ`-free is `ℤ[G]`-free (diagonal action). -/
theorem free_T_left [Module.Free (MonoidAlgebra ℤ G) X] [Module.Free ℤ X'] :
    Module.Free (MonoidAlgebra ℤ G) (T G X X') := by
  let ι := Module.Free.ChooseBasisIndex (MonoidAlgebra ℤ G) X
  let b := Module.Free.chooseBasis (MonoidAlgebra ℤ G) X
  let κ := Module.Free.ChooseBasisIndex ℤ X'
  let c := Module.Free.chooseBasis ℤ X'
  let E1 : X ≃ₗ[ℤ] (ι →₀ MonoidAlgebra ℤ G) := b.repr.restrictScalars ℤ
  have h1 : ∀ g x, E1 (mrep X g x) = Representation.free ℤ G ι g (E1 x) := fun g x => by
    rw [Representation.free_apply_eq_smul]; exact b.repr.map_smul _ _
  let eA := asModuleLinearEquivOfEquiv <|
    (Representation.Equiv.mk (ρ := mrep X) (σ := Representation.free ℤ G ι) E1
      fun g => LinearMap.ext (h1 g)).tprod (Representation.Equiv.refl (mrep X'))
  let eB := asModuleLinearEquivOfEquiv <| Representation.Equiv.mk
    (ρ := (Representation.free ℤ G ι).tprod (mrep X'))
    (σ := (Representation.free ℤ G ι).tprod (Representation.trivial ℤ G X'))
    (untwEquiv (mrep X')) (untwEquiv_comm (mrep X'))
  let eC := asModuleLinearEquivOfEquiv <|
    (Representation.Equiv.refl (Representation.free ℤ G ι)).tprod
      (Representation.Equiv.mk (ρ := Representation.trivial ℤ G X')
        (σ := Representation.trivial ℤ G (κ →₀ ℤ)) c.repr fun _ => rfl)
  let eD := asModuleLinearEquivOfEquiv <|
    Representation.Equiv.mk (σ := Representation.free ℤ G (ι × κ)) (ffinEquiv ι κ)
      (ffinEquiv_comm ι κ)
  haveI := Representation.free_asModule_free ℤ G (ι × κ)
  exact Module.Free.of_equiv ((eA.trans eB).trans (eC.trans eD)).symm

lemma tcomm_comm (g : G) :
    (TensorProduct.comm ℤ X' X).toLinearMap ∘ₗ ((mrep X').tprod (mrep X)) g =
      ((mrep X).tprod (mrep X')) g ∘ₗ (TensorProduct.comm ℤ X' X).toLinearMap := by
  apply TensorProduct.ext'
  intro x y
  simp [Representation.tprod_apply]

/-- The symmetric version: `ℤ`-free `⊗` `ℤ[G]`-free is `ℤ[G]`-free. -/
theorem free_T_right [Module.Free ℤ X] [Module.Free (MonoidAlgebra ℤ G) X'] :
    Module.Free (MonoidAlgebra ℤ G) (T G X X') :=
  haveI : Module.Free (MonoidAlgebra ℤ G) (T G X' X) := free_T_left
  Module.Free.of_equiv (asModuleLinearEquivOfEquiv <|
    Representation.Equiv.mk (ρ := (mrep X').tprod (mrep X))
    (σ := (mrep X).tprod (mrep X')) (TensorProduct.comm ℤ X' X) tcomm_comm)

end Free

/-! ### Projective modules are `ℤ`-free; diagonal tensor products are projective -/

section Proj

variable {X X' : Type} [AddCommGroup X] [Module (MonoidAlgebra ℤ G) X] [AddCommGroup X']
  [Module (MonoidAlgebra ℤ G) X']

/-- Projective `ℤ[G]`-modules are `ℤ`-free (`ℤ`-projective modules over the PID `ℤ` are free). -/
theorem zfree [Module.Projective (MonoidAlgebra ℤ G) X] : Module.Free ℤ X :=
  have : Module.Projective ℤ X := .trans ℤ (MonoidAlgebra ℤ G) X
  Module.Free.of_injective_of_projective_of_isPrincipalIdealRing LinearMap.id
    Function.injective_id

/-- **Diagonal tensor products with a projective factor are projective.** -/
theorem proj_T [Module.Projective (MonoidAlgebra ℤ G) X] [Module.Free ℤ X'] :
    Module.Projective (MonoidAlgebra ℤ G) (T G X X') := by
  obtain ⟨s, hs⟩ := Module.projective_def'.mp ‹Module.Projective (MonoidAlgebra ℤ G) X›
  haveI : Module.Free (MonoidAlgebra ℤ G) (T G (X →₀ MonoidAlgebra ℤ G) X') := free_T_left
  refine Module.Projective.of_split (tmap s LinearMap.id)
    (tmap (Finsupp.linearCombination (MonoidAlgebra ℤ G) id) LinearMap.id) ?_
  apply LinearMap.ext
  intro z
  rw [LinearMap.comp_apply, tmap_tmap _ _ _ _ z, hs, LinearMap.id_comp, tmap_apply, zlin_id,
    zlin_id, TensorProduct.map_id]
  rfl

end Proj

/-! ### Finiteness -/

lemma finite_T [Finite G] {X X' Y Y' : Type} [AddCommGroup X] [Module (MonoidAlgebra ℤ G) X]
    [AddCommGroup X'] [Module (MonoidAlgebra ℤ G) X'] [AddCommGroup Y]
    [Module (MonoidAlgebra ℤ G) Y] [AddCommGroup Y'] [Module (MonoidAlgebra ℤ G) Y']
    [Module.Finite (MonoidAlgebra ℤ G) X] [Module.Finite (MonoidAlgebra ℤ G) X']
    (f : Y →ₗ[MonoidAlgebra ℤ G] X) (hf : Function.Injective f)
    (f' : Y' →ₗ[MonoidAlgebra ℤ G] X') (hf' : Function.Injective f') :
    Module.Finite (MonoidAlgebra ℤ G) (T G Y Y') := by
  haveI : Module.Finite ℤ X := Module.Finite.trans (MonoidAlgebra ℤ G) X
  haveI : Module.Finite ℤ X' := Module.Finite.trans (MonoidAlgebra ℤ G) X'
  haveI : Module.Finite ℤ Y := Module.Finite.of_injective (zlin f) hf
  haveI : Module.Finite ℤ Y' := Module.Finite.of_injective (zlin f') hf'
  exact Module.Finite.of_restrictScalars_finite ℤ (MonoidAlgebra ℤ G) _

/-! ### Exactness over `ℤ` -/

section ZExact

variable {X X' Y Y' : Type} [AddCommGroup X] [AddCommGroup X'] [AddCommGroup Y]
  [AddCommGroup Y'] (ι : Y →ₗ[ℤ] X) (ι' : Y' →ₗ[ℤ] X') (μ : X →ₗ[ℤ] Y) (μ' : X' →ₗ[ℤ] Y')
  {m m' : ℤ}

include μ μ' in
/-- `X ⊗ X' = im (X ⊗ Y') + im (Y ⊗ X')`. -/
theorem z_surj (hμ : ∀ x, ι (μ x) = m • x) (hμ' : ∀ x, ι' (μ' x) = m' • x)
    (hcop : IsCoprime m m') (c : X ⊗[ℤ] X') :
    ∃ (a : X ⊗[ℤ] Y') (b : Y ⊗[ℤ] X'),
      TensorProduct.map LinearMap.id ι' a + TensorProduct.map ι LinearMap.id b = c := by
  obtain ⟨u, v, huv⟩ := hcop
  induction c using TensorProduct.induction_on with
  | zero => exact ⟨0, 0, by simp⟩
  | tmul x x' =>
    refine ⟨v • (x ⊗ₜ μ' x'), u • (μ x ⊗ₜ x'), ?_⟩
    simp only [map_smul, TensorProduct.map_tmul, LinearMap.id_apply, hμ, hμ', smul_tmul',
      tmul_smul, ← mul_smul]
    rw [← add_tmul, ← add_smul, show m' * v + u * m = 1 by rw [← huv]; ring, one_smul]
  | add c₁ c₂ h₁ h₂ =>
    obtain ⟨a₁, b₁, e₁⟩ := h₁
    obtain ⟨a₂, b₂, e₂⟩ := h₂
    exact ⟨a₁ + a₂, b₁ + b₂, by rw [map_add, map_add, ← e₁, ← e₂]; abel⟩

/-- `ι ⊗ id` is injective if `ι` is and the other factor is flat. -/
theorem z_inj {Z : Type} [AddCommGroup Z] [Module.Flat ℤ Z] (hι : Function.Injective ι) :
    Function.Injective (TensorProduct.map ι (LinearMap.id : Z →ₗ[ℤ] Z)) :=
  Module.Flat.rTensor_preserves_injective_linearMap ι hι

/-- The kernel of `(a, b) ↦ a + b` is the image of `Y ⊗ Y'`. -/
theorem z_ker [Module.Flat ℤ X'] (hι : Function.Injective ι) (hι' : Function.Injective ι')
    (hμ : ∀ x, ι (μ x) = m • x) (hμ' : ∀ x, ι' (μ' x) = m' • x)
    (hcop : IsCoprime m m') (a : X ⊗[ℤ] Y') (b : Y ⊗[ℤ] X')
    (h : TensorProduct.map LinearMap.id ι' a + TensorProduct.map ι LinearMap.id b = 0) :
    ∃ z : Y ⊗[ℤ] Y', TensorProduct.map ι LinearMap.id z = a ∧
      TensorProduct.map LinearMap.id ι' z = -b := by
  obtain ⟨u, v, huv⟩ := hcop
  have hμι' : ∀ y, μ' (ι' y) = m' • y := fun y => hι' (by rw [hμ', map_smul])
  -- `m • a` comes from `Y ⊗ Y'`
  have A1 : TensorProduct.map ι LinearMap.id (TensorProduct.map μ LinearMap.id a) = m • a := by
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
    have : (TensorProduct.map (ι ∘ₗ μ) (LinearMap.id ∘ₗ LinearMap.id) : X ⊗[ℤ] Y' →ₗ[ℤ] _) =
        m • LinearMap.id :=
      TensorProduct.ext' fun x y => by simp [hμ, smul_tmul']
    rw [this]; rfl
  -- `m' • a` comes from `Y ⊗ Y'`
  have A2 : TensorProduct.map LinearMap.id μ' (TensorProduct.map LinearMap.id ι' a) = m' • a := by
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
    have : (TensorProduct.map (LinearMap.id ∘ₗ LinearMap.id) (μ' ∘ₗ ι') :
        X ⊗[ℤ] Y' →ₗ[ℤ] _) = m' • LinearMap.id :=
      TensorProduct.ext' fun x y => by simp [hμι', tmul_smul]
    rw [this]; rfl
  have A3 : TensorProduct.map LinearMap.id μ' (TensorProduct.map ι LinearMap.id b) =
      TensorProduct.map ι LinearMap.id (TensorProduct.map LinearMap.id μ' b) := by
    rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← TensorProduct.map_comp,
      ← TensorProduct.map_comp]
    rfl
  have hb : TensorProduct.map LinearMap.id ι' a = -TensorProduct.map ι LinearMap.id b :=
    eq_neg_of_add_eq_zero_left h
  set z : Y ⊗[ℤ] Y' := u • TensorProduct.map μ LinearMap.id a +
    v • (-TensorProduct.map LinearMap.id μ' b) with hz
  have hza : TensorProduct.map ι LinearMap.id z = a := by
    rw [hz, map_add, map_smul, map_smul, A1, map_neg, ← A3, ← map_neg, ← hb, A2, smul_smul,
      smul_smul, ← add_smul, huv, one_smul]
  refine ⟨z, hza, ?_⟩
  apply z_inj ι hι
  have e1 : TensorProduct.map ι (LinearMap.id : X' →ₗ[ℤ] X')
      (TensorProduct.map LinearMap.id ι' z) =
      TensorProduct.map LinearMap.id ι' (TensorProduct.map ι LinearMap.id z) := by
    rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← TensorProduct.map_comp,
      ← TensorProduct.map_comp]
    rfl
  rw [e1, hza, hb, map_neg]

end ZExact

/-! ### Assembly -/

section Assembly

variable {X X' : Type} [AddCommGroup X] [Module (MonoidAlgebra ℤ G) X] [AddCommGroup X']
  [Module (MonoidAlgebra ℤ G) X']

/-- `ι ⊗ ι'` both ways round. -/
theorem z_comp {X X' Y Y' : Type} [AddCommGroup X] [AddCommGroup X'] [AddCommGroup Y]
    [AddCommGroup Y'] (ι : Y →ₗ[ℤ] X) (ι' : Y' →ₗ[ℤ] X') (z : Y ⊗[ℤ] Y') :
    TensorProduct.map LinearMap.id ι' (TensorProduct.map ι LinearMap.id z) =
      TensorProduct.map ι LinearMap.id (TensorProduct.map LinearMap.id ι' z) := by
  rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← TensorProduct.map_comp,
    ← TensorProduct.map_comp]
  rfl

/-- **[OS02, Prop. C.3 (ii)]**, given free submodules `Y ↪ X`, `Y' ↪ X'` of coprime exponents. -/
theorem stablyFree_of_sub [Finite G] {Y Y' : Type} [AddCommGroup Y]
    [Module (MonoidAlgebra ℤ G) Y] [AddCommGroup Y'] [Module (MonoidAlgebra ℤ G) Y']
    [Module.Finite (MonoidAlgebra ℤ G) X]
    [Module.Projective (MonoidAlgebra ℤ G) X] [Module.Finite (MonoidAlgebra ℤ G) X']
    [Module.Projective (MonoidAlgebra ℤ G) X'] [Module.Free (MonoidAlgebra ℤ G) Y]
    [Module.Free (MonoidAlgebra ℤ G) Y'] (j : Y →ₗ[MonoidAlgebra ℤ G] X)
    (j' : Y' →ₗ[MonoidAlgebra ℤ G] X') (hj : Function.Injective j)
    (hj' : Function.Injective j') (m m' : ℤ) (hm : ∀ x : X, ∃ y, j y = m • x)
    (hm' : ∀ x : X', ∃ y, j' y = m' • x) (hcop : IsCoprime m m') :
    Module.IsStablyFree (MonoidAlgebra ℤ G) (T G X X') := by
  haveI := zfree (G := G) (X := X)
  haveI := zfree (G := G) (X := X')
  haveI := zfree (G := G) (X := Y)
  haveI := zfree (G := G) (X := Y')
  let ι := zlin j
  let ι' := zlin j'
  have hι : Function.Injective ι := hj
  have hι' : Function.Injective ι' := hj'
  choose μf hμf using hm
  choose μf' hμf' using hm'
  let μ : X →ₗ[ℤ] Y := (AddMonoidHom.mk' μf (fun x y => hj (by
    rw [map_add, hμf, hμf, hμf, smul_add]))).toIntLinearMap
  let μ' : X' →ₗ[ℤ] Y' := (AddMonoidHom.mk' μf' (fun x y => hj' (by
    rw [map_add, hμf', hμf', hμf', smul_add]))).toIntLinearMap
  have hμ : ∀ x, ι (μ x) = m • x := hμf
  have hμ' : ∀ x, ι' (μ' x) = m' • x := hμf'
  let φ : T G X Y' × T G Y X' →ₗ[MonoidAlgebra ℤ G] T G X X' :=
    (tmap LinearMap.id j').coprod (tmap j LinearMap.id)
  let ψ : T G Y Y' →ₗ[MonoidAlgebra ℤ G] T G X Y' × T G Y X' :=
    (tmap j LinearMap.id).prod (-tmap LinearMap.id j')
  have hφ : ∀ p : T G X Y' × T G Y X', φ p =
      TensorProduct.map LinearMap.id ι' p.1 + TensorProduct.map ι LinearMap.id p.2 :=
    fun _ => rfl
  have hψ1 : ∀ z, (ψ z).1 = TensorProduct.map ι LinearMap.id z := fun _ => rfl
  have hψ2 : ∀ z, (ψ z).2 = -TensorProduct.map LinearMap.id ι' z := fun _ => rfl
  have hsurj : Function.Surjective φ := fun c => by
    obtain ⟨a, b, h⟩ := z_surj ι ι' μ μ' hμ hμ' hcop c
    exact ⟨(a, b), (hφ _).trans h⟩
  have hinj : Function.Injective ψ := by
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro z hz
    rw [LinearMap.mem_ker] at hz
    have h1 : TensorProduct.map ι LinearMap.id z = 0 := (hψ1 z).symm.trans (congrArg Prod.fst hz)
    exact (Submodule.mem_bot _).mpr (z_inj ι hι (h1.trans (map_zero _).symm))
  have hrange : LinearMap.range ψ = LinearMap.ker φ := by
    apply le_antisymm
    · rintro _ ⟨z, rfl⟩
      rw [LinearMap.mem_ker]
      refine (hφ _).trans ?_
      rw [hψ1, hψ2, map_neg]
      exact add_neg_eq_zero.mpr (z_comp ι ι' z)
    · intro p hp
      rw [LinearMap.mem_ker] at hp
      obtain ⟨z, hz1, hz2⟩ := z_ker ι ι' μ μ' hι hι' hμ hμ' hcop p.1 p.2 ((hφ p).symm.trans hp)
      refine ⟨z, Prod.ext ((hψ1 z).trans hz1) ?_⟩
      refine (hψ2 z).trans ?_
      rw [hz2]; exact neg_neg _
  haveI : Module.Projective (MonoidAlgebra ℤ G) (T G X X') := proj_T
  haveI : Module.Free (MonoidAlgebra ℤ G) (T G X Y') := free_T_right
  haveI : Module.Free (MonoidAlgebra ℤ G) (T G Y X') := free_T_left
  haveI : Module.Free (MonoidAlgebra ℤ G) (T G Y Y') := free_T_left
  haveI : Module.Finite (MonoidAlgebra ℤ G) (T G Y Y') := finite_T j hj j' hj'
  let e2 : T G Y Y' ≃ₗ[MonoidAlgebra ℤ G] LinearMap.ker φ :=
    (LinearEquiv.ofInjective ψ hinj).trans (LinearEquiv.ofEq _ _ hrange)
  obtain ⟨eφ⟩ := φ.nonempty_linearEquiv_ker_prod_of_surjective hsurj
  let E : (T G X X' × T G Y Y') ≃ₗ[MonoidAlgebra ℤ G] (T G X Y' × T G Y X') :=
    (LinearEquiv.prodComm (MonoidAlgebra ℤ G) _ _).trans
      ((e2.prodCongr (LinearEquiv.refl (MonoidAlgebra ℤ G) _)).trans eφ.symm)
  haveI : Module.Free (MonoidAlgebra ℤ G) (T G X X' × T G Y Y') := Module.Free.of_equiv E.symm
  exact Module.IsStablyFree.of_free_prod (MonoidAlgebra ℤ G) (T G X X') (T G Y Y')

/-- `n • x ∈ F` for `n` the (finite) order of `X ⧸ F`. -/
private lemma card_smul_mem (F : Submodule (MonoidAlgebra ℤ G) X) (x : X) :
    ((Nat.card (X ⧸ F) : ℕ) : ℤ) • x ∈ F := by
  rw [← Submodule.Quotient.mk_eq_zero, natCast_zsmul]
  change F.mkQ _ = 0
  rw [map_nsmul]
  exact card_nsmul_eq_zero'

/-- **[OS02, Prop. C.3]** for `ℤ[G]`-modules. -/
theorem stablyFree_T [Finite G] [Module.Finite (MonoidAlgebra ℤ G) X]
    [Module.Projective (MonoidAlgebra ℤ G) X] [Module.Finite (MonoidAlgebra ℤ G) X']
    [Module.Projective (MonoidAlgebra ℤ G) X'] :
    Module.IsStablyFree (MonoidAlgebra ℤ G) (T G X X') := by
  obtain ⟨F, hF, hFfin, -⟩ := swan G X ‹_› ‹_› 1 one_pos
  haveI := hF
  haveI := hFfin
  obtain ⟨F', hF', -, hcop⟩ := swan G X' ‹_› ‹_› (Nat.card (X ⧸ F)) Nat.card_pos
  haveI := hF'
  exact stablyFree_of_sub F.subtype F'.subtype Subtype.val_injective Subtype.val_injective _ _
    (fun x => ⟨⟨_, card_smul_mem F x⟩, rfl⟩) (fun x => ⟨⟨_, card_smul_mem F' x⟩, rfl⟩)
    (Nat.isCoprime_iff_coprime.mpr hcop.symm)

end Assembly

/-- The diagonal tensor product of representations is `T` of their modules. -/
noncomputable def tprodEquivT {P P' : Type} [AddCommGroup P] [AddCommGroup P']
    (ρ : Representation ℤ G P) (ρ' : Representation ℤ G P') :
    (ρ.tprod ρ').asModule ≃ₗ[MonoidAlgebra ℤ G] T G ρ.asModule ρ'.asModule :=
  asModuleLinearEquivOfEquiv <|
    (Representation.Equiv.mk (σ := mrep ρ.asModule)
        ρ.asModuleEquiv.symm.toAddEquiv.toIntLinearEquiv
        fun g => LinearMap.ext fun v => ρ.asModuleEquiv_symm_map_rho g v).tprod
      (Representation.Equiv.mk (σ := mrep ρ'.asModule)
        ρ'.asModuleEquiv.symm.toAddEquiv.toIntLinearEquiv
        fun g => LinearMap.ext fun v => ρ'.asModuleEquiv_symm_map_rho g v)

end CDCompact.OSAlgebra

namespace CDCompact

open OSAlgebra in
/-- **[OS02, Prop. C.3]**. If `P, P'` are finitely generated projective
`ℤ[G]`-modules, then `P ⊗_ℤ P'` with the diagonal action is stably free.

**[OS02, Prop. C.3]**, from Swan's theorem `swan` (`Cited/Swan/`). -/
theorem osPropC3 :
    ∀ (G : Type) [Group G] [Finite G] (P P' : Type) [AddCommGroup P] [AddCommGroup P']
      (ρ : Representation ℤ G P) (ρ' : Representation ℤ G P'),
      Module.Finite (MonoidAlgebra ℤ G) ρ.asModule →
      Module.Projective (MonoidAlgebra ℤ G) ρ.asModule →
      Module.Finite (MonoidAlgebra ℤ G) ρ'.asModule →
      Module.Projective (MonoidAlgebra ℤ G) ρ'.asModule →
      Module.IsStablyFree (MonoidAlgebra ℤ G) (ρ.tprod ρ').asModule := by
  intro G _ _ P P' _ _ ρ ρ' hfin hproj hfin' hproj'
  haveI : Module.IsStablyFree (MonoidAlgebra ℤ G) (T G ρ.asModule ρ'.asModule) :=
    stablyFree_T
  exact Module.IsStablyFree.equiv (tprodEquivT ρ ρ').symm

end CDCompact
