/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.Weyl
import CDCompact.Shared.AlgebraicTopology.Smith.GModule
import CDCompact.Shared.Algebra.ChainComplex.Homology

/-!
# `H`-fixed chains of a `G`-complex versus chains of its Weyl complex

`C.weyl H` is the `H`-fixed part of `C` as a complex for `W = N(H)/H`. Its homology
`M = HomC (C.weyl H).dG k` is the `ℤ[W]`-module that [OS02, Prop. 1.7] is about. This file is the
dictionary with the `H`-fixed chains of `C`:
* `toW` restricts a chain to the `H`-fixed cells; `fromW` includes back. On `H`-fixed chains they
  are inverse (`fromW_toW`, `toW_fromW`), and they commute with `d` (`weyl_d_toW`) and with the
  action of `N(H)` (`act_toW`).
* `cls x ∈ M` is the class of an `H`-fixed cycle `x` of `C`:
  - `cls_eq_zero_iff`: it vanishes iff `x` bounds an `H`-fixed chain;
  - `cls_surjective`: every class has this form;
  - `cls_act`: `cls (n • x) = [n] • cls x` for `n ∈ N(H)`.
-/

open Finsupp MulAction Set CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ) (H : Subgroup G)

/-- The normalizer of `H`. -/
abbrev NH : Subgroup G := Subgroup.normalizer (H : Set G)

/-- `W = N(H)/H`. -/
abbrev WH : Type := NH H ⧸ H.subgroupOf (NH H)

lemma mem_fixT_iff {n : ℕ} (s : C.S n) :
    (∀ m ∈ H.subgroupOf (NH H), m • s = s) ↔ s ∈ C.FixOf (H : Set G) n := by
  constructor
  · intro h k hk
    exact h ⟨k, Subgroup.le_normalizer hk⟩ (Subgroup.mem_subgroupOf.mpr hk)
  · intro h m hm
    exact h (m : G) (Subgroup.mem_subgroupOf.mp hm)

/-- The underlying cell of a cell of the Weyl complex. -/
def wv (n : ℕ) : (C.weyl H).S n → C.S n := fun s => s.1

lemma wv_injective (n : ℕ) : Function.Injective (C.wv H n) := Subtype.val_injective

/-- Restriction to the `H`-fixed cells. -/
noncomputable def toW (n : ℕ) : (C.S n →₀ ℤ) →ₗ[ℤ] ((C.weyl H).S n →₀ ℤ) :=
  Finsupp.lcomapDomain (C.wv H n) (C.wv_injective H n)

/-- Inclusion of the `H`-fixed cells. -/
noncomputable def fromW (n : ℕ) : ((C.weyl H).S n →₀ ℤ) →ₗ[ℤ] (C.S n →₀ ℤ) :=
  Finsupp.lmapDomain ℤ ℤ (C.wv H n)

variable {C H}

lemma toW_apply {n : ℕ} (x : C.S n →₀ ℤ) (s : (C.weyl H).S n) :
    C.toW H n x s = x (C.wv H n s) := rfl

lemma toW_fromW {n : ℕ} (y : (C.weyl H).S n →₀ ℤ) : C.toW H n (C.fromW H n y) = y := by
  ext s
  rw [toW_apply, fromW, lmapDomain_apply, mapDomain_apply_of_injective (C.wv_injective H n)]

lemma fromW_mem {n : ℕ} (y : (C.weyl H).S n →₀ ℤ) :
    C.fromW H n y ∈ supported ℤ ℤ (C.FixOf (H : Set G) n) := by
  rw [fromW, lmapDomain_apply]
  refine supported_mono ?_ (mapDomain_mem_image (C.wv H n)
    (show y ∈ supported ℤ ℤ univ by rw [supported_univ]; trivial))
  rintro _ ⟨s, -, rfl⟩
  exact (mem_fixT_iff C H s.1).mp s.2

lemma fromW_toW {n : ℕ} {x : C.S n →₀ ℤ} (hx : x ∈ supported ℤ ℤ (C.FixOf (H : Set G) n)) :
    C.fromW H n (C.toW H n x) = x := by
  rw [fromW, lmapDomain_apply]
  refine mapDomain_comapDomain (C.wv H n) (C.wv_injective H n) x fun s hs => ?_
  exact ⟨⟨s, (mem_fixT_iff C H s).mpr ((mem_supported ℤ x).mp hx hs)⟩, rfl⟩

lemma fromW_injective {n : ℕ} : Function.Injective (C.fromW H n) := fun a b h => by
  rw [← toW_fromW a, h, toW_fromW]

/-- `d` commutes with the inclusion. -/
lemma d_fromW {n : ℕ} (y : (C.weyl H).S (n + 1) →₀ ℤ) :
    C.d n (C.fromW H (n + 1) y) = C.fromW H n ((C.weyl H).d n y) :=
  (C.res (NH H)).fixQ_d_comm (H.subgroupOf (NH H)) n y

/-- `d` commutes with the restriction, on `H`-fixed chains. -/
lemma weyl_d_toW {n : ℕ} {x : C.S (n + 1) →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (C.FixOf (H : Set G) (n + 1))) :
    (C.weyl H).d n (C.toW H (n + 1) x) = C.toW H n (C.d n x) := by
  apply fromW_injective (C := C) (H := H)
  rw [← d_fromW, fromW_toW hx, fromW_toW (C.d_mem_fixOf _ hx)]

/-- The action of `N(H)` on the inclusion. -/
lemma fromW_act {n : ℕ} (m : NH H) (y : (C.weyl H).S n →₀ ℤ) :
    C.fromW H n (act ℤ (QuotientGroup.mk m : WH H) y) = act ℤ (m : G) (C.fromW H n y) := by
  simp only [fromW, lmapDomain_apply, act]
  rw [← mapDomain_comp, ← mapDomain_comp]
  rfl

lemma act_mem_fixOf {n : ℕ} (m : NH H) {x : C.S n →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (C.FixOf (H : Set G) n)) :
    act ℤ (m : G) x ∈ supported ℤ ℤ (C.FixOf (H : Set G) n) := by
  have : act ℤ (m : G) x = C.fromW H n (act ℤ (QuotientGroup.mk m : WH H) (C.toW H n x)) := by
    rw [fromW_act, fromW_toW hx]
  rw [this]; exact fromW_mem _

/-- The action of `N(H)` on the restriction. -/
lemma act_toW {n : ℕ} (m : NH H) {x : C.S n →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (C.FixOf (H : Set G) n)) :
    act ℤ (QuotientGroup.mk m : WH H) (C.toW H n x) = C.toW H n (act ℤ (m : G) x) := by
  apply fromW_injective (C := C) (H := H)
  rw [fromW_act, fromW_toW hx, fromW_toW (act_mem_fixOf m hx)]

/-! ### Classes in the `ℤ[W]`-homology -/

/-- `H`-fixed cycles of `C` in shifted degree `k + 1`. -/
noncomputable def FixCyc (C : PermComplex.{0} G ℤ) (H : Subgroup G) (k : ℕ) : Submodule ℤ (C.S (k + 1) →₀ ℤ) :=
  supported ℤ ℤ (C.FixOf (H : Set G) (k + 1)) ⊓ LinearMap.ker (C.d k)

lemma toW_mem_cycZ {k : ℕ} (x : FixCyc C H k) :
    (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv.symm (C.toW H (k + 1) x.1) ∈
      ChainComplex.cycZ (C.weyl H).dG (k + 1) := by
  show (C.weyl H).dG k _ = 0
  apply (permRep (WH H) ((C.weyl H).S k)).asModuleEquiv.injective
  rw [dG_apply, LinearEquiv.apply_symm_apply, weyl_d_toW x.2.1, x.2.2, map_zero, map_zero]

/-- **The class of an `H`-fixed cycle** in `M = H_k(W-complex)`. -/
noncomputable def cls (k : ℕ) : FixCyc C H k →+ ChainComplex.HomC (C.weyl H).dG (k + 1) where
  toFun x := Submodule.Quotient.mk ⟨_, toW_mem_cycZ x⟩
  map_zero' := by
    rw [Submodule.Quotient.mk_eq_zero]
    exact ⟨0, by simp [map_zero]⟩
  map_add' x y := by
    rw [← Submodule.Quotient.mk_add]
    congr 1
    exact Subtype.ext (by simp [map_add])

lemma cls_apply {k : ℕ} (x : FixCyc C H k) :
    cls k x = Submodule.Quotient.mk ⟨_, toW_mem_cycZ x⟩ := rfl

/-- **`cls x = 0` iff `x` bounds an `H`-fixed chain.** -/
theorem cls_eq_zero_iff {k : ℕ} (x : FixCyc C H k) :
    cls k x = 0 ↔ ∃ v ∈ supported ℤ ℤ (C.FixOf (H : Set G) (k + 2)), C.d (k + 1) v = x.1 := by
  rw [cls_apply, Submodule.Quotient.mk_eq_zero]
  constructor
  · rintro ⟨w, hw⟩
    let w0 : (C.weyl H).S (k + 2) →₀ ℤ := (permRep (WH H) _).asModuleEquiv w
    refine ⟨C.fromW H (k + 2) w0, fromW_mem _, ?_⟩
    have hw' : (C.weyl H).d (k + 1) w0 = C.toW H (k + 1) x.1 := by
      have hw2 : (C.weyl H).dG (k + 1) w =
          (permRep (WH H) _).asModuleEquiv.symm (C.toW H (k + 1) x.1) := hw
      have := congrArg (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv hw2
      rwa [dG_apply, LinearEquiv.apply_symm_apply] at this
    rw [d_fromW, hw', fromW_toW x.2.1]
  · rintro ⟨v, hv, hvx⟩
    refine ⟨(permRep (WH H) _).asModuleEquiv.symm (C.toW H (k + 2) v), ?_⟩
    apply (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv.injective
    show _ = (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv
      ((permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv.symm (C.toW H (k + 1) x.1))
    rw [dG_apply, LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply, weyl_d_toW hv, hvx]

/-- **Every class is the class of an `H`-fixed cycle.** -/
theorem cls_surjective {k : ℕ} : Function.Surjective (cls (C := C) (H := H) k) := by
  intro q
  obtain ⟨⟨y, hy⟩, rfl⟩ := Submodule.Quotient.mk_surjective _ q
  let y0 : (C.weyl H).S (k + 1) →₀ ℤ := (permRep (WH H) _).asModuleEquiv y
  have hy0 : (C.weyl H).d k y0 = 0 := by
    have : (C.weyl H).dG k y = 0 := hy
    have := congrArg (permRep (WH H) ((C.weyl H).S k)).asModuleEquiv this
    rwa [dG_apply, map_zero] at this
  refine ⟨⟨C.fromW H (k + 1) y0, fromW_mem _, ?_⟩, ?_⟩
  · show C.d k _ = 0
    rw [d_fromW, hy0, map_zero]
  · rw [cls_apply]
    congr 1
    apply Subtype.ext
    apply (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv.injective
    rw [LinearEquiv.apply_symm_apply, toW_fromW]

lemma act_mem_fixCyc {k : ℕ} (m : NH H) (x : FixCyc C H k) :
    act ℤ (m : G) x.1 ∈ FixCyc C H k :=
  ⟨act_mem_fixOf m x.2.1, by
    show C.d k _ = 0
    rw [C.equivariant, x.2.2, map_zero]⟩

/-- **The `N(H)`-action on classes.** -/
theorem cls_act {k : ℕ} (m : NH H) (x : FixCyc C H k) :
    cls k ⟨_, act_mem_fixCyc m x⟩ =
      (MonoidAlgebra.of ℤ (WH H) (QuotientGroup.mk m)) • cls k x := by
  rw [cls_apply, cls_apply, ← Submodule.Quotient.mk_smul]
  congr 1
  apply Subtype.ext
  apply (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv.injective
  rw [LinearEquiv.apply_symm_apply]
  change _ = (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv
    ((MonoidAlgebra.of ℤ (WH H) (QuotientGroup.mk m)) •
      (permRep (WH H) ((C.weyl H).S (k + 1))).asModuleEquiv.symm (C.toW H (k + 1) x.1))
  rw [Representation.asModuleEquiv_map_smul, LinearEquiv.apply_symm_apply,
    Representation.asAlgebraHom_of, permRep_apply, act_toW m x.2.1]

end CDCompact.Smith.PermComplex
