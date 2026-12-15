/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.KunnethTensor
import CDCompact.Shared.RepresentationTheory.Basic

/-!
# Künneth for `D = C ⊗ C̃[1]`: the `ℤ[G]`-structure

* `equivAsModuleOfEquivariant`: an equivariant additive bijection `X ≃ V` onto a representation
  is an isomorphism of `ℤ[G]`-modules `X ≃ ρ.asModule` (reusable);
* `actZ`, `zrEquivCycZ_actZ`: the raw `G`-action on cycles matches the `ℤ[G]`-action;
* `tensL_act`, `cycTensor_act`: `a ⊗ b` is equivariant for the diagonal action;
* `homC_tensor_equiv_2k1`: **`H_{2k+1}(D) ≅ M ⊗ M`** with the diagonal action;
* the three facts are assembled into `OSChain.Tensor.kunnethPerm` in `OS/S1/Prop17Kunneth.lean`
  (the form used for [OS02, Prop. 1.7]).
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G]

/-! ### Upgrading equivariant additive bijections -/

/-- **An equivariant additive bijection onto a representation is a `ℤ[G]`-isomorphism.** -/
noncomputable def equivAsModuleOfEquivariant {X V : Type} [AddCommGroup X]
    [Module (MonoidAlgebra ℤ G) X] [AddCommGroup V] [Module ℤ V] (ρ : Representation ℤ G V)
    (e : X ≃+ V) (he : ∀ (g : G) x, e (MonoidAlgebra.of ℤ G g • x) = ρ g (e x)) :
    X ≃ₗ[MonoidAlgebra ℤ G] ρ.asModule where
  toFun x := ρ.asModuleEquiv.symm (e x)
  invFun v := e.symm (ρ.asModuleEquiv v)
  map_add' x y := by rw [map_add, map_add]
  map_smul' r x := by
    apply ρ.asModuleEquiv.injective
    rw [RingHom.id_apply, LinearEquiv.apply_symm_apply, Representation.asModuleEquiv_map_smul,
      LinearEquiv.apply_symm_apply]
    induction r using MonoidAlgebra.induction_on generalizing x with
    | of g => rw [Representation.asAlgebraHom_of, he]
    | add a b ha hb => rw [add_smul, map_add, ha, hb, map_add, LinearMap.add_apply]
    | smul c a ha =>
      refine Int.induction_on c ?_ ?_ ?_
      · rw [zero_smul, zero_smul, map_zero, map_zero, LinearMap.zero_apply]
      · intro n ih
        rw [add_smul, one_smul, add_smul, map_add, ih, ha, map_add, LinearMap.add_apply]
      · intro n ih
        rw [sub_smul, one_smul, sub_smul, map_sub, ih, ha, map_sub, LinearMap.sub_apply]
  left_inv x := by
    show e.symm (ρ.asModuleEquiv (ρ.asModuleEquiv.symm (e x))) = x
    rw [LinearEquiv.apply_symm_apply, AddEquiv.symm_apply_apply]
  right_inv v := by
    show ρ.asModuleEquiv.symm (e (e.symm (ρ.asModuleEquiv v))) = v
    rw [AddEquiv.apply_symm_apply, LinearEquiv.symm_apply_apply]

/-! ### The raw action on cycles -/

/-- The action of `g` on the cycles `Zr X.d m`. -/
noncomputable def actZ (X : PermComplex.{0} G ℤ) (m : ℕ) (g : G) : Zr X.d m →ₗ[ℤ] Zr X.d m :=
  (act ℤ g ∘ₗ (Zr X.d m).subtype).codRestrict (Zr X.d m) (fun z => by
    rw [LinearMap.mem_ker, LinearMap.comp_apply, Submodule.subtype_apply, X.equivariant,
      LinearMap.mem_ker.mp z.2, map_zero])

lemma zrEquivCycZ_actZ (X : PermComplex.{0} G ℤ) (m : ℕ) (g : G) (z : Zr X.d m) :
    zrEquivCycZ X m (actZ X m g z) = MonoidAlgebra.of ℤ G g • zrEquivCycZ X m z := by
  apply Subtype.ext
  show (permRep G (X.S (m + 1))).asModuleEquiv.symm (permRep G (X.S (m + 1)) g z.1) = _
  rw [Representation.asModuleEquiv_symm_map_rho]
  rfl

lemma hrEquivHomC_mk (X : PermComplex.{0} G ℤ) (m : ℕ) (z : Zr X.d m) :
    hrEquivHomC X m (Submodule.Quotient.mk z) = Submodule.Quotient.mk (zrEquivCycZ X m z) := rfl

lemma hrEquivHomC_actZ (X : PermComplex.{0} G ℤ) (m : ℕ) (g : G) (z : Zr X.d m) :
    hrEquivHomC X m (Submodule.Quotient.mk (actZ X m g z)) =
      MonoidAlgebra.of ℤ G g • hrEquivHomC X m (Submodule.Quotient.mk z) := by
  rw [hrEquivHomC_mk, hrEquivHomC_mk, zrEquivCycZ_actZ, Submodule.Quotient.mk_smul]

/-! ### Equivariance of `a ⊗ b` -/

lemma tensL_act (A B : PermComplex.{0} G ℤ) (i j : ℕ) (g : G) (x : A.S (i + 2) →₀ ℤ)
    (y : B.S (j + 2) →₀ ℤ) :
    tensL A B i j (act ℤ g x) (act ℤ g y) = act ℤ g (tensL A B i j x y) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | single a c =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | single b e =>
      rw [act_single, act_single, tensL_single, tensL_single, act_single]
      rfl

variable {C : PermComplex.{0} G ℤ} {k : ℕ}

lemma cycTensor_act (g : G) (a b : Zr C.d (k + 1)) :
    cycTensor C k (actZ C (k + 1) g a) (actZ C (k + 1) g b) =
      actZ (tensorC C (shiftC C)) (2 * k + 2) g (cycTensor C k a b) := by
  apply Subtype.ext
  apply mapDomain_injective Subtype.val_injective
  rw [cycTensor_val]
  erw [mapDomain_val_act C (2 * k + 3) g, cycTensor_val]
  exact tensL_act C (shiftC C) k (k + 1) g a.1 b.1

/-! ### `H_{2k+1}(D) ≅ M ⊗ M` -/

/-- The `ℤ`-linear iso `M ⊗ M ≃ H_{2k+1}(D)`, through raw homology. -/
noncomputable def psiEquiv (P : ProjData C k) :
    TensorProduct ℤ (HomC C.dG (k + 2)) (HomC C.dG (k + 2)) ≃ₗ[ℤ]
      HomC (tensorC C (shiftC C)).dG (2 * k + 3) :=
  ((TensorProduct.congr (hrEquivHomC C (k + 1)) (hrEquivHomC C (k + 1))).symm.trans
    (kappaEquiv P)).trans (hrEquivHomC (tensorC C (shiftC C)) (2 * k + 2))

lemma psiEquiv_mk (P : ProjData C k) (a b : Zr C.d (k + 1)) :
    psiEquiv P (hrEquivHomC C (k + 1) (Submodule.Quotient.mk a) ⊗ₜ
        hrEquivHomC C (k + 1) (Submodule.Quotient.mk b)) =
      hrEquivHomC (tensorC C (shiftC C)) (2 * k + 2)
        (Submodule.Quotient.mk (cycTensor C k a b)) := by
  simp only [psiEquiv, LinearEquiv.trans_apply, TensorProduct.congr_symm_tmul,
    LinearEquiv.symm_apply_apply]
  rfl

lemma psiEquiv_equivariant (P : ProjData C k) (g : G)
    (t : TensorProduct ℤ (HomC C.dG (k + 2)) (HomC C.dG (k + 2))) :
    psiEquiv P (((Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2))).tprod
        (Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2)))) g t) =
      MonoidAlgebra.of ℤ G g • psiEquiv P t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, smul_add]
  | tmul m n =>
    obtain ⟨a, rfl⟩ := (hrEquivHomC C (k + 1)).surjective m
    obtain ⟨b, rfl⟩ := (hrEquivHomC C (k + 1)).surjective n
    induction a using Submodule.Quotient.induction_on with
    | H a =>
    induction b using Submodule.Quotient.induction_on with
    | H b =>
    rw [Representation.tprod_apply, TensorProduct.map_tmul, Representation.ofModule'_apply,
      Representation.ofModule'_apply, ← hrEquivHomC_actZ, ← hrEquivHomC_actZ, psiEquiv_mk, psiEquiv_mk, cycTensor_act,
      hrEquivHomC_actZ]

/-- **`H_{2k+1}(C ⊗ C̃[1]) ≅ M ⊗ M`** with the diagonal action, as `ℤ[G]`-modules. -/
noncomputable def homC_tensor_equiv_2k1 (P : ProjData C k) :
    HomC (tensorC C (shiftC C)).dG (2 * k + 3) ≃ₗ[MonoidAlgebra ℤ G]
      ((Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2))).tprod
        (Representation.ofModule' (k := ℤ) (G := G) (HomC C.dG (k + 2)))).asModule :=
  equivAsModuleOfEquivariant _ (psiEquiv P).symm.toAddEquiv (fun g x => by
    have h := psiEquiv_equivariant P g ((psiEquiv P).symm x)
    rw [LinearEquiv.apply_symm_apply] at h
    exact ((psiEquiv P).symm_apply_eq).mpr h.symm)

end Tensor

end CDCompact.Smith.PermComplex
